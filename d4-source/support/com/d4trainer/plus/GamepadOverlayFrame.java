package com.d4trainer.plus;

import android.content.Context;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.widget.FrameLayout;

/**
 * Root overlay FrameLayout for the Trainer menu window (host.k).
 * Zero overhead in touch-only / non-focusable states; whenever the overlay window
 * owns Android input focus (Numeric/Text Input modals, Confirm dialogs, Color Studio
 * hex input, Manage Car/Weapon List, Bodyguard inputs, Global Search), intercepts
 * hardware Gamepad/Joystick/D-Pad events and routes them directly to GamepadManager
 * so controllers never stall when :game's AInputQueue loses focus to :trainer.
 */
public final class GamepadOverlayFrame extends FrameLayout {
    private final c.v host;

    public GamepadOverlayFrame(Context context, c.v host) {
        super(context);
        this.host = host;
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        if (event != null && GamepadManager.onOverlayKeyEvent(host, event)) {
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    @Override
    public boolean dispatchGenericMotionEvent(MotionEvent event) {
        if (event != null && GamepadManager.onOverlayMotionEvent(host, event)) {
            return true;
        }
        return super.dispatchGenericMotionEvent(event);
    }

    @Override
    protected void onDetachedFromWindow() {
        GamepadManager.onOverlayDetached();
        super.onDetachedFromWindow();
    }
}
