.class interface abstract Lcom/drivedeck/rear/FramePicker$Callback;
.super Ljava/lang/Object;
.source "FramePicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/FramePicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Callback"
.end annotation


# virtual methods
.method public abstract cancelled()V
.end method

.method public abstract done(FFFFF)V
.end method

.method public abstract surface(Landroid/view/Surface;)V
.end method

.method public abstract touch(Landroid/view/View;Landroid/view/MotionEvent;)V
.end method
