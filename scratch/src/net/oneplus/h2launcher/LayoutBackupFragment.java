package net.oneplus.h2launcher;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.support.v4.app.Fragment;
import android.text.InputType;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

public class LayoutBackupFragment extends Fragment {
    private static final int REQ_EXPORT = 4101;
    private static final int REQ_IMPORT = 4102;

    // Existing verified resource IDs
    private static final int DRAWABLE_BACK_GREY = 0x7f0200d7;
    private static final int DRAWABLE_ACTIONBAR_RIPPLE = 0x7f020053;
    private static final int DRAWABLE_ROW_RIPPLE = 0x7f0201ae;
    private static final int COLOR_BG = 0x7f0e00c3;
    private static final int COLOR_CARD_BG = 0x7f0e00bc;
    private static final int COLOR_TEXT = 0x7f0e00be;
    private static final int COLOR_SUBTITLE = 0x7f0e00bd;
    private static final int COLOR_ACCENT = 0x7f0e020b;
    private static final int COLOR_DIVIDER = 0x7f0e02f9;
    private static final int DIMEN_ACTIONBAR_HEIGHT = 0x7f0c002b;
    private static final int DIMEN_STATUS_BAR_HEIGHT = 0x7f0c0138;

    // New backup string resource IDs
    private static final int STR_TITLE = 0x7f0b0147;
    private static final int STR_ACTION_CREATE = 0x7f0b014a;
    private static final int STR_ACTION_IMPORT = 0x7f0b014b;
    private static final int STR_ACTION_RESTORE = 0x7f0b014c;
    private static final int STR_ACTION_EXPORT = 0x7f0b014d;
    private static final int STR_ACTION_RENAME = 0x7f0b014e;
    private static final int STR_ACTION_DELETE = 0x7f0b014f;
    private static final int STR_CURRENT_SUMMARY = 0x7f0b0150;
    private static final int STR_AUTO_HINT = 0x7f0b0151;
    private static final int STR_EMPTY = 0x7f0b0152;
    private static final int STR_TAG_AUTO = 0x7f0b0153;
    private static final int STR_ITEM_META = 0x7f0b0154;
    private static final int STR_CREATE_TITLE = 0x7f0b0155;
    private static final int STR_NAME_HINT = 0x7f0b0156;
    private static final int STR_DEFAULT_NAME = 0x7f0b0157;
    private static final int STR_RESTORE_TITLE = 0x7f0b015a;
    private static final int STR_RESTORE_MESSAGE = 0x7f0b015b;
    private static final int STR_DELETE_TITLE = 0x7f0b015c;
    private static final int STR_DELETE_MESSAGE = 0x7f0b015d;
    private static final int STR_RENAME_TITLE = 0x7f0b015e;
    private static final int STR_IMPORT_PROMPT_TITLE = 0x7f0b015f;
    private static final int STR_IMPORT_PROMPT_MESSAGE = 0x7f0b0160;
    private static final int STR_TOAST_CREATED = 0x7f0b0161;
    private static final int STR_TOAST_RESTORED = 0x7f0b0162;
    private static final int STR_TOAST_EXPORTED = 0x7f0b0163;
    private static final int STR_TOAST_DELETED = 0x7f0b0164;
    private static final int STR_TOAST_RENAMED = 0x7f0b0165;
    private static final int STR_TOAST_FAILED = 0x7f0b0166;
    private static final int STR_RESTORE_NOW = 0x7f0b0168;
    private static final int STR_LATER = 0x7f0b0169;

    private final Handler mMainHandler = new Handler(Looper.getMainLooper());
    private TextView mSummaryView;
    private LinearLayout mListContainer;
    private boolean mBusy;
    private String mPendingExportFileName;

    private int dp(float value) {
        Resources res = getResources();
        if (res == null) {
            return (int) (value * 3.0f);
        }
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value, res.getDisplayMetrics());
    }

    private int getSystemDimen(String name, int fallbackResId, int fallbackPx) {
        Resources res = getResources();
        if (res == null) {
            return fallbackPx;
        }
        int id = res.getIdentifier(name, "dimen", "android");
        if (id != 0) {
            return res.getDimensionPixelSize(id);
        }
        if (fallbackResId != 0) {
            try {
                return res.getDimensionPixelSize(fallbackResId);
            } catch (Throwable ignored) {
            }
        }
        return fallbackPx;
    }

    private void setKeepAliveForResult(boolean keepAlive) {
        Activity activity = getActivity();
        if (activity instanceof CustomizationSettingsActivity) {
            ((CustomizationSettingsActivity) activity).setKeepAliveForResult(keepAlive);
        }
    }

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        final Context context = getActivity();
        Resources res = getResources();
        int bgColor = res.getColor(COLOR_BG);
        int cardBgColor = res.getColor(COLOR_CARD_BG);
        int textColor = res.getColor(COLOR_TEXT);
        int subtitleColor = res.getColor(COLOR_SUBTITLE);
        int accentColor = res.getColor(COLOR_ACCENT);
        int dividerColor = res.getColor(COLOR_DIVIDER);
        int actionBarHeight = res.getDimensionPixelSize(DIMEN_ACTIONBAR_HEIGHT);
        int statusBarHeight = getSystemDimen("status_bar_height", DIMEN_STATUS_BAR_HEIGHT, dp(24));
        int navBarHeight = getSystemDimen("navigation_bar_height", 0, dp(16));

        LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(bgColor);
        root.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // Top action bar with status bar inset padding
        LinearLayout actionBarWrapper = new LinearLayout(context);
        actionBarWrapper.setOrientation(LinearLayout.VERTICAL);
        actionBarWrapper.setBackgroundColor(bgColor);
        actionBarWrapper.setPadding(0, statusBarHeight, 0, 0);

        LinearLayout actionBar = new LinearLayout(context);
        actionBar.setOrientation(LinearLayout.HORIZONTAL);
        actionBar.setGravity(Gravity.CENTER_VERTICAL);
        actionBar.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, actionBarHeight));

        ImageView backBtn = new ImageView(context);
        backBtn.setImageResource(DRAWABLE_BACK_GREY);
        backBtn.setBackgroundResource(DRAWABLE_ACTIONBAR_RIPPLE);
        backBtn.setScaleType(ImageView.ScaleType.CENTER);
        backBtn.setLayoutParams(new LinearLayout.LayoutParams(actionBarHeight, ViewGroup.LayoutParams.MATCH_PARENT));
        backBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Activity a = getActivity();
                if (a != null) {
                    a.onBackPressed();
                }
            }
        });
        actionBar.addView(backBtn);

        TextView titleView = new TextView(context);
        titleView.setText(getString(STR_TITLE));
        titleView.setTextColor(textColor);
        titleView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18.0f);
        titleView.setSingleLine(true);
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
        titleLp.leftMargin = dp(8);
        titleLp.rightMargin = dp(16);
        titleView.setLayoutParams(titleLp);
        actionBar.addView(titleView);

        actionBarWrapper.addView(actionBar);
        root.addView(actionBarWrapper);

        View topDivider = new View(context);
        topDivider.setBackgroundColor(dividerColor);
        topDivider.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 1));
        root.addView(topDivider);

        // Header summary card
        LinearLayout headerCard = new LinearLayout(context);
        headerCard.setOrientation(LinearLayout.VERTICAL);
        headerCard.setBackgroundColor(cardBgColor);
        headerCard.setPadding(dp(16), dp(14), dp(16), dp(14));

        mSummaryView = new TextView(context);
        mSummaryView.setTextColor(textColor);
        mSummaryView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.0f);
        mSummaryView.setTypeface(Typeface.DEFAULT_BOLD);
        headerCard.addView(mSummaryView);

        TextView hintView = new TextView(context);
        hintView.setText(getString(STR_AUTO_HINT));
        hintView.setTextColor(subtitleColor);
        hintView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hintLp.topMargin = dp(4);
        hintView.setLayoutParams(hintLp);
        headerCard.addView(hintView);

        // Action buttons row
        LinearLayout btnRow = new LinearLayout(context);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams btnRowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        btnRowLp.topMargin = dp(12);
        btnRow.setLayoutParams(btnRowLp);

        TextView createBtn = new TextView(context);
        createBtn.setText(getString(STR_ACTION_CREATE));
        createBtn.setTextColor(0xffffffff);
        createBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.0f);
        createBtn.setGravity(Gravity.CENTER);
        createBtn.setPadding(dp(12), dp(10), dp(12), dp(10));
        GradientDrawable createBg = new GradientDrawable();
        createBg.setColor(accentColor);
        createBg.setCornerRadius(dp(6));
        createBtn.setBackground(createBg);
        LinearLayout.LayoutParams createLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
        createLp.rightMargin = dp(6);
        createBtn.setLayoutParams(createLp);
        createBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showCreateBackupDialog();
            }
        });
        btnRow.addView(createBtn);

        TextView importBtn = new TextView(context);
        importBtn.setText(getString(STR_ACTION_IMPORT));
        importBtn.setTextColor(accentColor);
        importBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.0f);
        importBtn.setGravity(Gravity.CENTER);
        importBtn.setPadding(dp(12), dp(10), dp(12), dp(10));
        GradientDrawable importBg = new GradientDrawable();
        importBg.setColor(0x00000000);
        importBg.setStroke(dp(1), accentColor);
        importBg.setCornerRadius(dp(6));
        importBtn.setBackground(importBg);
        LinearLayout.LayoutParams importLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
        importLp.leftMargin = dp(6);
        importBtn.setLayoutParams(importLp);
        importBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startImportPicker();
            }
        });
        btnRow.addView(importBtn);

        headerCard.addView(btnRow);
        root.addView(headerCard);

        View headerDivider = new View(context);
        headerDivider.setBackgroundColor(dividerColor);
        headerDivider.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 1));
        root.addView(headerDivider);

        // Scrollable backup list
        ScrollView scrollView = new ScrollView(context);
        scrollView.setFillViewport(true);
        scrollView.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.0f));

        mListContainer = new LinearLayout(context);
        mListContainer.setOrientation(LinearLayout.VERTICAL);
        mListContainer.setPadding(0, 0, 0, navBarHeight + dp(16));
        scrollView.addView(mListContainer, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        root.addView(scrollView);
        return root;
    }

    @Override
    public void onResume() {
        super.onResume();
        setKeepAliveForResult(false);
        refreshList();
    }

    private void refreshList() {
        final Context ctx = getActivity();
        if (ctx == null) {
            return;
        }
        final Context appCtx = ctx.getApplicationContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final int[] stats = LayoutBackupManager.getCurrentLayoutStats(appCtx);
                final List<LayoutBackupManager.BackupEntry> entries = LayoutBackupManager.listBackups(appCtx);
                mMainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (!isAdded() || getActivity() == null) {
                            return;
                        }
                        renderList(stats, entries);
                    }
                });
            }
        }).start();
    }

    private void renderList(int[] stats, List<LayoutBackupManager.BackupEntry> entries) {
        Context context = getActivity();
        if (context == null || mListContainer == null || mSummaryView == null) {
            return;
        }
        Resources res = getResources();
        int textColor = res.getColor(COLOR_TEXT);
        int subtitleColor = res.getColor(COLOR_SUBTITLE);
        int accentColor = res.getColor(COLOR_ACCENT);
        int dividerColor = res.getColor(COLOR_DIVIDER);

        mSummaryView.setText(getString(STR_CURRENT_SUMMARY,
                Integer.valueOf(stats[0]), Integer.valueOf(stats[1]),
                Integer.valueOf(stats[2]), Integer.valueOf(stats[3])));

        mListContainer.removeAllViews();
        if (entries == null || entries.isEmpty()) {
            TextView empty = new TextView(context);
            empty.setText(getString(STR_EMPTY));
            empty.setTextColor(subtitleColor);
            empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.0f);
            empty.setGravity(Gravity.CENTER);
            empty.setPadding(dp(24), dp(48), dp(24), dp(48));
            empty.setLineSpacing(dp(4), 1.0f);
            mListContainer.addView(empty);
            return;
        }

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US);
        String autoTagText = getString(STR_TAG_AUTO);
        String restoreText = getString(STR_ACTION_RESTORE);

        for (int i = 0; i < entries.size(); i++) {
            final LayoutBackupManager.BackupEntry entry = entries.get(i);
            LinearLayout row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setBackgroundResource(DRAWABLE_ROW_RIPPLE);
            row.setPadding(dp(16), dp(12), dp(12), dp(12));
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showEntryActionsDialog(entry);
                }
            });

            LinearLayout infoCol = new LinearLayout(context);
            infoCol.setOrientation(LinearLayout.VERTICAL);
            infoCol.setLayoutParams(new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

            LinearLayout titleRow = new LinearLayout(context);
            titleRow.setOrientation(LinearLayout.HORIZONTAL);
            titleRow.setGravity(Gravity.CENTER_VERTICAL);

            TextView nameView = new TextView(context);
            nameView.setText(entry.name);
            nameView.setTextColor(textColor);
            nameView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.0f);
            nameView.setSingleLine(true);
            nameView.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams nameLp = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
            nameView.setLayoutParams(nameLp);
            titleRow.addView(nameView);

            TextView gridBadge = new TextView(context);
            gridBadge.setText(entry.gridColumns + "×" + entry.gridRows);
            gridBadge.setTextColor(accentColor);
            gridBadge.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.0f);
            gridBadge.setPadding(dp(6), dp(1), dp(6), dp(1));
            GradientDrawable badgeBg = new GradientDrawable();
            badgeBg.setColor(0x1a2196f3);
            badgeBg.setCornerRadius(dp(4));
            gridBadge.setBackground(badgeBg);
            LinearLayout.LayoutParams badgeLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            badgeLp.leftMargin = dp(6);
            gridBadge.setLayoutParams(badgeLp);
            titleRow.addView(gridBadge);

            if (entry.auto) {
                TextView autoBadge = new TextView(context);
                autoBadge.setText(autoTagText);
                autoBadge.setTextColor(subtitleColor);
                autoBadge.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
                autoBadge.setPadding(dp(5), dp(1), dp(5), dp(1));
                GradientDrawable autoBg = new GradientDrawable();
                autoBg.setColor(0x14000000);
                autoBg.setCornerRadius(dp(4));
                autoBadge.setBackground(autoBg);
                LinearLayout.LayoutParams autoLp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                autoLp.leftMargin = dp(4);
                autoBadge.setLayoutParams(autoLp);
                titleRow.addView(autoBadge);
            }

            infoCol.addView(titleRow);

            String dateStr = sdf.format(new Date(entry.createdAt));
            TextView metaView = new TextView(context);
            metaView.setText(getString(STR_ITEM_META, dateStr,
                    Integer.valueOf(entry.screenCount),
                    Integer.valueOf(entry.itemCount),
                    Integer.valueOf(entry.folderCount)));
            metaView.setTextColor(subtitleColor);
            metaView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            LinearLayout.LayoutParams metaLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            metaLp.topMargin = dp(3);
            metaView.setLayoutParams(metaLp);
            infoCol.addView(metaView);

            row.addView(infoCol);

            TextView restoreBtn = new TextView(context);
            restoreBtn.setText(restoreText);
            restoreBtn.setTextColor(accentColor);
            restoreBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            restoreBtn.setTypeface(Typeface.DEFAULT_BOLD);
            restoreBtn.setPadding(dp(12), dp(8), dp(12), dp(8));
            restoreBtn.setBackgroundResource(DRAWABLE_ROW_RIPPLE);
            LinearLayout.LayoutParams restoreLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            restoreLp.leftMargin = dp(6);
            restoreBtn.setLayoutParams(restoreLp);
            restoreBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmRestore(entry);
                }
            });
            row.addView(restoreBtn);

            mListContainer.addView(row);

            if (i < entries.size() - 1) {
                View div = new View(context);
                div.setBackgroundColor(dividerColor);
                LinearLayout.LayoutParams divLp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, 1);
                divLp.leftMargin = dp(16);
                div.setLayoutParams(divLp);
                mListContainer.addView(div);
            }
        }
    }

    private void showCreateBackupDialog() {
        final Activity activity = getActivity();
        if (activity == null || mBusy) {
            return;
        }
        int cols = Utilities.getDesktopGridColumns(activity);
        int rows = Utilities.getDesktopGridRows(activity);
        String dateStr = new SimpleDateFormat("MM-dd HH:mm", Locale.US).format(new Date());
        String defaultName = getString(STR_DEFAULT_NAME,
                Integer.valueOf(cols), Integer.valueOf(rows), dateStr);

        final EditText input = new EditText(activity);
        input.setInputType(InputType.TYPE_CLASS_TEXT);
        input.setHint(getString(STR_NAME_HINT));
        input.setText(defaultName);
        input.setSelection(defaultName.length());

        FrameLayout wrapper = new FrameLayout(activity);
        int pad = dp(20);
        wrapper.setPadding(pad, dp(8), pad, 0);
        wrapper.addView(input);

        new AlertDialog.Builder(activity)
                .setTitle(getString(STR_CREATE_TITLE))
                .setView(wrapper)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        performCreateBackup(input.getText().toString());
                    }
                })
                .show();
    }

    private void showEntryActionsDialog(final LayoutBackupManager.BackupEntry entry) {
        final Activity activity = getActivity();
        if (activity == null || mBusy) {
            return;
        }
        CharSequence[] items = new CharSequence[] {
                getString(STR_ACTION_RESTORE),
                getString(STR_ACTION_EXPORT),
                getString(STR_ACTION_RENAME),
                getString(STR_ACTION_DELETE)
        };
        new AlertDialog.Builder(activity)
                .setTitle(entry.name)
                .setItems(items, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            confirmRestore(entry);
                        } else if (which == 1) {
                            startExportPicker(entry);
                        } else if (which == 2) {
                            showRenameDialog(entry);
                        } else if (which == 3) {
                            confirmDelete(entry);
                        }
                    }
                })
                .show();
    }

    private void showRenameDialog(final LayoutBackupManager.BackupEntry entry) {
        final Activity activity = getActivity();
        if (activity == null || mBusy) {
            return;
        }
        final EditText input = new EditText(activity);
        input.setInputType(InputType.TYPE_CLASS_TEXT);
        input.setHint(getString(STR_NAME_HINT));
        input.setText(entry.name);
        input.setSelection(entry.name.length());

        FrameLayout wrapper = new FrameLayout(activity);
        int pad = dp(20);
        wrapper.setPadding(pad, dp(8), pad, 0);
        wrapper.addView(input);

        new AlertDialog.Builder(activity)
                .setTitle(getString(STR_RENAME_TITLE))
                .setView(wrapper)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        final String newName = input.getText().toString().trim();
                        if (TextUtils.isEmpty(newName)) {
                            return;
                        }
                        final Context appCtx = activity.getApplicationContext();
                        mBusy = true;
                        new Thread(new Runnable() {
                            @Override
                            public void run() {
                                final boolean ok = LayoutBackupManager.renameBackup(appCtx, entry.fileName, newName);
                                mMainHandler.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        mBusy = false;
                                        if (!isAdded() || getActivity() == null) {
                                            return;
                                        }
                                        if (ok) {
                                            showToast(getString(STR_TOAST_RENAMED));
                                            refreshList();
                                        } else {
                                            showToast(getString(STR_TOAST_FAILED, "rename"));
                                        }
                                    }
                                });
                            }
                        }).start();
                    }
                })
                .show();
    }

    private void confirmDelete(final LayoutBackupManager.BackupEntry entry) {
        final Activity activity = getActivity();
        if (activity == null || mBusy) {
            return;
        }
        new AlertDialog.Builder(activity)
                .setTitle(getString(STR_DELETE_TITLE))
                .setMessage(getString(STR_DELETE_MESSAGE, entry.name))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(getString(STR_ACTION_DELETE), new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        final Context appCtx = activity.getApplicationContext();
                        mBusy = true;
                        new Thread(new Runnable() {
                            @Override
                            public void run() {
                                final boolean ok = LayoutBackupManager.deleteBackup(appCtx, entry.fileName);
                                mMainHandler.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        mBusy = false;
                                        if (!isAdded() || getActivity() == null) {
                                            return;
                                        }
                                        if (ok) {
                                            showToast(getString(STR_TOAST_DELETED));
                                            refreshList();
                                        } else {
                                            showToast(getString(STR_TOAST_FAILED, "delete"));
                                        }
                                    }
                                });
                            }
                        }).start();
                    }
                })
                .show();
    }

    private void confirmRestore(final LayoutBackupManager.BackupEntry entry) {
        final Activity activity = getActivity();
        if (activity == null || mBusy) {
            return;
        }
        new AlertDialog.Builder(activity)
                .setTitle(getString(STR_RESTORE_TITLE))
                .setMessage(getString(STR_RESTORE_MESSAGE, entry.name,
                        Integer.valueOf(entry.gridColumns), Integer.valueOf(entry.gridRows),
                        Integer.valueOf(entry.screenCount), Integer.valueOf(entry.itemCount),
                        Integer.valueOf(entry.folderCount)))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(getString(STR_ACTION_RESTORE), new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        performRestore(entry);
                    }
                })
                .show();
    }

    private void performCreateBackup(final String customName) {
        Activity activity = getActivity();
        if (activity == null || mBusy) {
            return;
        }
        final Context appCtx = activity.getApplicationContext();
        mBusy = true;
        new Thread(new Runnable() {
            @Override
            public void run() {
                String error = null;
                try {
                    LayoutBackupManager.createManualBackup(appCtx, customName);
                } catch (Throwable t) {
                    error = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
                }
                final String finalError = error;
                mMainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        mBusy = false;
                        if (!isAdded() || getActivity() == null) {
                            return;
                        }
                        if (finalError == null) {
                            showToast(getString(STR_TOAST_CREATED));
                            refreshList();
                        } else {
                            showToast(getString(STR_TOAST_FAILED, finalError));
                        }
                    }
                });
            }
        }).start();
    }

    private void performRestore(final LayoutBackupManager.BackupEntry entry) {
        Activity activity = getActivity();
        if (activity == null || mBusy) {
            return;
        }
        final Context appCtx = activity.getApplicationContext();
        mBusy = true;
        new Thread(new Runnable() {
            @Override
            public void run() {
                String error = null;
                try {
                    LayoutBackupManager.restoreBackup(appCtx, entry.fileName);
                } catch (Throwable t) {
                    error = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
                }
                final String finalError = error;
                mMainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        mBusy = false;
                        Activity host = getActivity();
                        if (!isAdded() || host == null) {
                            return;
                        }
                        if (finalError == null) {
                            showToast(getString(STR_TOAST_RESTORED));
                            LayoutBackupManager.triggerLauncherRecreate(host);
                        } else {
                            showToast(getString(STR_TOAST_FAILED, finalError));
                        }
                    }
                });
            }
        }).start();
    }

    private void startExportPicker(LayoutBackupManager.BackupEntry entry) {
        if (mBusy) {
            return;
        }
        mPendingExportFileName = entry.fileName;
        String ts = new SimpleDateFormat("yyyyMMdd_HHmm", Locale.US).format(new Date(entry.createdAt));
        String suggestedName = "H2Launcher_" + entry.gridColumns + "x" + entry.gridRows + "_" + ts + ".json";
        Intent intent = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("application/json");
        intent.putExtra(Intent.EXTRA_TITLE, suggestedName);
        setKeepAliveForResult(true);
        try {
            startActivityForResult(intent, REQ_EXPORT);
        } catch (Throwable t) {
            setKeepAliveForResult(false);
            showToast(getString(STR_TOAST_FAILED, t.getMessage() != null ? t.getMessage() : "picker"));
        }
    }

    private void startImportPicker() {
        if (mBusy) {
            return;
        }
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        setKeepAliveForResult(true);
        try {
            startActivityForResult(intent, REQ_IMPORT);
        } catch (Throwable t) {
            setKeepAliveForResult(false);
            showToast(getString(STR_TOAST_FAILED, t.getMessage() != null ? t.getMessage() : "picker"));
        }
    }

    @Override
    public void onActivityResult(int requestCode, int resultCode, Intent data) {
        setKeepAliveForResult(false);
        if (resultCode != Activity.RESULT_OK || data == null || data.getData() == null) {
            return;
        }
        final Uri uri = data.getData();
        Activity activity = getActivity();
        if (activity == null) {
            return;
        }
        final Context appCtx = activity.getApplicationContext();

        if (requestCode == REQ_EXPORT && !TextUtils.isEmpty(mPendingExportFileName)) {
            final String fileName = mPendingExportFileName;
            mPendingExportFileName = null;
            mBusy = true;
            new Thread(new Runnable() {
                @Override
                public void run() {
                    String error = null;
                    try {
                        LayoutBackupManager.exportBackupToUri(appCtx, fileName, uri);
                    } catch (Throwable t) {
                        error = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
                    }
                    final String finalError = error;
                    mMainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            mBusy = false;
                            if (!isAdded() || getActivity() == null) {
                                return;
                            }
                            if (finalError == null) {
                                showToast(getString(STR_TOAST_EXPORTED));
                            } else {
                                showToast(getString(STR_TOAST_FAILED, finalError));
                            }
                        }
                    });
                }
            }).start();
        } else if (requestCode == REQ_IMPORT) {
            mBusy = true;
            new Thread(new Runnable() {
                @Override
                public void run() {
                    LayoutBackupManager.BackupEntry imported = null;
                    String error = null;
                    try {
                        imported = LayoutBackupManager.importBackupFromUri(appCtx, uri);
                    } catch (Throwable t) {
                        error = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
                    }
                    final LayoutBackupManager.BackupEntry finalEntry = imported;
                    final String finalError = error;
                    mMainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            mBusy = false;
                            Activity host = getActivity();
                            if (!isAdded() || host == null) {
                                return;
                            }
                            if (finalError == null && finalEntry != null) {
                                refreshList();
                                new AlertDialog.Builder(host)
                                        .setTitle(getString(STR_IMPORT_PROMPT_TITLE))
                                        .setMessage(getString(STR_IMPORT_PROMPT_MESSAGE,
                                                finalEntry.name,
                                                Integer.valueOf(finalEntry.gridColumns),
                                                Integer.valueOf(finalEntry.gridRows)))
                                        .setNegativeButton(getString(STR_LATER), null)
                                        .setPositiveButton(getString(STR_RESTORE_NOW), new DialogInterface.OnClickListener() {
                                            @Override
                                            public void onClick(DialogInterface dialog, int which) {
                                                performRestore(finalEntry);
                                            }
                                        })
                                        .show();
                            } else {
                                showToast(getString(STR_TOAST_FAILED, finalError != null ? finalError : "import"));
                            }
                        }
                    });
                }
            }).start();
        }
    }

    private void showToast(String message) {
        Activity activity = getActivity();
        if (activity != null) {
            Toast.makeText(activity, message, Toast.LENGTH_SHORT).show();
        }
    }
}
