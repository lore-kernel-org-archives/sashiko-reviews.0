Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053503;
	b=vRiZxnN+KOQTYRYyBjH2VchCnpFkpWZFX8esEIQdk9AnQR7IKojxyhSNbyHI0F2gSYer
	 7dtz24irN650ZaEAHFvizenyZrCJhNwWRV4nJKEbEQp+435qU9gWEzvwqABonIioIsoM5
	 I6hsyPG0JDZfQA1gDWZ8Ggx7/rORXCqGfALQAQ3hw0CIi9LGjwC3xVsGeGqf1c+opvUKq
	 SiegJp1iVNyWrOBdgLyXckZShYf4KjNdnWSyS8jUhgyCkyGYtpc4n3EtT5s8ne9LChAs7
	 RUifL+TOF3UoFzC62C4VrY+jnclJ0cpYlc9TKXT5ak39xW97S+wTKhp6Yfl7lFKt6BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=C3xunL7+KU6SxbbJaLulQYZJWscbGxd5uqjRjbeoPto=;
	b=NCPrr1H7jUnHsZHxQy3vDo0mUdObklZJUvx9/ajqsC+CU5SVgeK9Cu2FPiywacswE+Df
	 ahSE6XRJg2GIrydXwUoarhnoJIdW1UMNNtkV/SLiQgyObHROxLTmtnZnCmyZPYPMR062n
	 mfa46dMzZgRFiw20zLEuNpSLx8KVA1HvskJalkRMKgiJQIpvd/IS/dsMBAQJbJw/Q+H4f
	 WIjAGJKcMVoNDado+oTfRtvCRP3HUBBZNC37m5XOnaR0ALvtypbPtQbt+7QA0RTNY4rjt
	 NEyUaPF3Vbr/ohkjOTLGnwNDW/JuSQ79OjohqK6QY02ZkcmgD5hqKAikCqOeitbDCIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiNIKAQR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F0C606A325
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 15:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F0C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiNIKAQR
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86210f31496so5761273a34.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 07:45:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053501; cv=none;
        d=google.com; s=arc-20260327;
        b=WIeD22x3yJ7Il37aX5N2p6FfUt30NqO9v9Jx6uxbMQeYfo+a2Q3elMxokNFoRkrjLW
         0Mk1wrp1NbArCvyhyi7t+U9TRCOYnk+5OyDjnaj2V5K9e2U1aiXBqJSOnZoWmuph5DeW
         zwayJzu/LMu2djPDbuAtvDg1A9xyv1uLzh97wCVZsc1AVrfms12+XZXNeBcpB/wBf5GG
         wiaiK08FD9BtvdV56ZVFG/LoqRMyVOTMIj/xmjXO9kez67/9GXAa+vof84JTMWphjl5G
         vSsIXWkZ3qvVrifvjE1bfEIR6FQM7ELp3jKGv7m7O1wnKdcT1nP19q2muN/GAVMkqRxk
         tSnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C3xunL7+KU6SxbbJaLulQYZJWscbGxd5uqjRjbeoPto=;
        fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
        b=Tf6X616Y300iKKGzrVzp4cSAKBkckUCBtQ2QUjYJuCyC3U12bmvJ3W1saHmEaXZfUH
         Nk+31VVHH/KsljhBpCsCnDbkCrnSc6oZ5/tjwnoR6K2UmXDtlCp2z6/laVg0f8/8kSSd
         w24/uHaftCuw80BYZunFsWZ7apxxp5UzYKBxtnw+WOyDclxtDSfDaygfiM9jWglIqHZw
         njCCS+ycaPNQVoP11HgVAk3O2j8HWpOhcTEaHrhj0Rnw7QD8WqxQsfDcYblZYWhOcUCx
         eQPysXlH5ogrlyh9JjEB7QFWogadfDJuu5i2k9CLfiWPG9k57Bl5K6ZwdWOlzcdIGCLn
         jyUg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053501; x=1796658301; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3xunL7+KU6SxbbJaLulQYZJWscbGxd5uqjRjbeoPto=;
        b=KiNIKAQRbFL8l0UF4sp1qTCPuEB6uuY8ONxppjzHWjXJVaZkgh3Szq2TPSHWXwP0km
         8/CN+a1oEbigKwSTPFVt7jQOmbhY2CCeBmeII30j1renRWioowV2j8N4BKUauw2K9+hK
         FFrjhSEHjHMkNNfwv0wpEtZIxd/w9yuqjJ/XHGFf3quYmYI88UnASyS3znjimnZzFYW9
         wkliQuYXDpsVu1shrjPlpibUptzo2qUp9qR0BRbtk9PQo034bC12KxVUeXf5vlqdSwiB
         BxfbuvVCTEc34XM7M4EGaAGXo+MW/UhffbbKnMqlLkR4qGnSYQ2VqW6lvwf1xgk2Am5O
         LV2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053501; x=1796658301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3xunL7+KU6SxbbJaLulQYZJWscbGxd5uqjRjbeoPto=;
        b=kvuNhUgrA/UWh45eXi3fDB8sLkDtAX4FMfuQCZXODGB8HzB9nHO7id5Th1YK6yGUZI
         KQAC03YOEpml9VUt8H7XQDP5SwvtHMG68sb4GRLEaXGoGS6EHb3w8vzTpi/tYa0ERw0Z
         yP9wujQnpZ8ZQs9Ntq+vZ8U7oXwC5QW7wh6qTJld1b2+XDswtFHhGn9DNsTOHDV9oq6C
         uidwFjKEhMKvOKKPGBho8hhpXsx90i5qZ0l3af2MyWIt01uYba0QKXwpz81bj3IXdtE7
         isapj+2XDLg4qEgoSqMcBnPD2/b8U5uhVb9hUpBOoZb3VHikzLL8TaVmvFBpkOW4KZqp
         emwA==
X-Gm-Message-State: APuU4Z8rUb1T1DWI8DRQCBYZQiIM6RDPRxfN1ioeaFRH/qpjQ6QckIFx
	WYiQ9Z+03Go6lZGERFuSHnKeOoYUSDAyEq0H5/C7p4o/L125ewbOS0ATnwa0ywox/2ki44HTOYi
	JHSfeE1oSIJdOVLkG7BlobnkHYfYRXhiTxytvL4E=
X-Gm-Gg: AZFdTZdxHcLKsyBpENf9vucETJd9Z09LVZReJKodoIznI4M9KQndO5BcaC2HpN32LIc
	EUwXpM+jnZbvXZG2/KtKjQypUNfSCy7dLVi3pBlxSeqBZFPkzi17T78+Mvx2E6U4NeXIe+hFJjb
	gCLt0Sua9YoifmtNs7cp4iSOgm9+lmyQXrCte+AbFQT4fq3S3XcJqcSyMzNs2Epj7jsl5OuLZxK
	JpubmNs87/dOE6+lYuaIlKYDjUPN8s9ke3ZTmiraQHgu78+4xW/wW0DIab7JramNSwid+1yvhry
	nwY36nYqBwEChPsALVLe7ID6C9o+IpJsVXkevZn0AD//cVwlqyekYnpZx9ChYG4Sws5WnTZotEE
	EQ6DAmtlQlv20NWzORmtkrb+2xlVtKo21u/SFPV6RDkt7/BPGENzIich1JhQj1Ulu5GaMq9WO32
	H9MLvCiiMXLkaKWquXSMSZsNulky0RLgE=
X-Received: by 2002:a05:6820:504e:b0:71b:193f:2eb1 with SMTP id
 006d021491bc7-71b391fd9c7mr23640530eaf.1.1796053501455; Mon, 30 Nov 2026
 07:45:01 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130144114.910972-1-hjf3108@gmail.com> <sashiko-outbox-241456@kernel.org>
In-Reply-To: <sashiko-outbox-241456@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:44:24 +0800
X-Gm-Features: Aa3M54oWL3BVeKeOfZXMjWhWGolWbDSp_RLxcz5ytZr62qFkhm3Q5QM4SbkwbCw
Message-ID: <CABOQOSUO=PaNY3-jBap1-6YH8SQhjTh8DzsS4eQ138nmGMFXpQ@mail.gmail.com>
Subject: Re: [PATCH v7] drm/tiny: trigger5: Add MCT Trigger 5 USB display driver
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 at 23:05, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] drm/tiny: trigger5: broken USB reset lifecycle in
>   trigger5_reset()
> - [Medium] drm/tiny: trigger5: bulk stream desync on mid-frame
>   trigger5_submit_urb() error
> - [Medium] drm/tiny: trigger5: unclipped src_rect in
>   trigger5_plane_atomic_update()
> - [Medium] drm/tiny: trigger5: unchecked state allocation in
>   trigger5_usb_probe()
> - [Medium] drm/tiny: trigger5: merged damage clips in
>   trigger5_plane_atomic_update()
> --
>
> commit df9c157b7b3d2d1f7206fd2ab41385fa827a0335
> Author: Ho Jie Feng <hjf3108@gmail.com>
>
> drm/tiny: trigger5: Add MCT Trigger 5 USB display driver
>
> This commit adds a DRM driver for MCT Trigger 5 USB 3 to HDMI/VGA display
> adapters, implementing modesetting, EDID retrieval, connector status
> polling, and chunked USB bulk framebuffer updates.
>
> > diff --git a/drivers/gpu/drm/tiny/trigger5.c b/drivers/gpu/drm/tiny/tri=
gger5.c
> > new file mode 100644
> > index 0000000000000..bae616e6daac2
> > --- /dev/null
> > +++ b/drivers/gpu/drm/tiny/trigger5.c
>
> [ ... ]
>
> > +static void trigger5_reset(struct trigger5_device *trigger5, int err)
> > +{
> > +     if (!atomic_xchg(&trigger5->needs_reset, 1))
> > +             usb_queue_reset_device(trigger5->intf);
> > +
> > +     drm_err(&trigger5->drm, "USB transfer failed: %d, resetting adapt=
er\n",
> > +             err);
> > +}
> > +
> > +static void trigger5_urb_complete(struct urb *urb)
> > +{
> > +     struct trigger5_transfer *transfer =3D urb->context;
> > +     struct trigger5_device *trigger5 =3D transfer->trigger5;
> > +
> > +     switch (urb->status) {
> > +     case -ENOENT:
> > +     case -ECONNRESET:
> > +     case -ESHUTDOWN:
> > +             break;
> > +     case 0:
> > +             if (urb->actual_length =3D=3D urb->transfer_buffer_length=
)
> > +                     break;
> > +             fallthrough;
> > +     default:
> > +             trigger5_reset(trigger5, urb->status);
> > +             break;
> > +     }
> > +
> > +     complete(&transfer->done);
> > +}
> > +
> > +static struct trigger5_transfer *
> > +trigger5_get_next_urb(struct trigger5_device *trigger5)
> > +{
> > +     struct trigger5_transfer *transfer =3D
> > +             &trigger5->transfers[trigger5->next_transfer];
> > +
> > +     if (atomic_read(&trigger5->needs_reset))
> > +             return ERR_PTR(-EIO);
> > +
> > +     if (!wait_for_completion_timeout(&transfer->done,
> > +                                      msecs_to_jiffies(TRIGGER5_BULK_T=
IMEOUT_MS))) {
> > +             trigger5_reset(trigger5, -ETIMEDOUT);
> > +             return ERR_PTR(-ETIMEDOUT);
> > +     }
> > +
> > +     trigger5->next_transfer =3D
> > +             (trigger5->next_transfer + 1) % TRIGGER5_NUM_URBS;
> > +
> > +     return transfer;
> > +}
>
> [Severity: High]
> Does trigger5_reset() cause usb_reset_device() to unbind the driver and
> unplug the active DRM device, or leave trigger5->needs_reset permanently
> set?
>
> Because trigger5_driver does not define pre_reset and post_reset callback=
s
> (reset_resume is only used when resuming a suspended device),
> usb_reset_device() forces an unbind via trigger5_usb_disconnect() ->
> drm_dev_unplug() instead of resetting the adapter in place.  Even if the
> device stays bound (for example, if usb_lock_device_for_reset() fails or
> after a reset/resume), nothing in the driver ever clears
> trigger5->needs_reset, so trigger5_get_next_urb() rejects all subsequent
> display updates with -EIO.
>
> In addition, trigger5_get_next_urb() only checks trigger5->needs_reset
> before wait_for_completion_timeout(), so if an in-flight URB fails while =
a
> caller is waiting, it still returns the transfer and allows the rest of t=
he
> frame to be submitted.  Finally, when trigger5_urb_complete() hits a shor=
t
> transfer with urb->status =3D=3D 0, falling through to default passes err=
 =3D 0
> to trigger5_reset().
>
> [ ... ]
>
> > +static void trigger5_plane_atomic_update(struct drm_plane *plane,
> > +                                      struct drm_atomic_commit *atomic=
_state)
> > +{
> > +     struct drm_plane_state *old_state =3D
> > +             drm_atomic_get_old_plane_state(atomic_state, plane);
> > +     struct drm_plane_state *state =3D
> > +             drm_atomic_get_new_plane_state(atomic_state, plane);
> > +     struct drm_shadow_plane_state *shadow_plane_state =3D
> > +             to_drm_shadow_plane_state(state);
> > +     struct trigger5_device *trigger5 =3D to_trigger5(plane->dev);
> > +     struct trigger5_transfer *transfer;
> > +     struct trigger5_bulk_header *header;
> > +     struct drm_rect current_rect, src_rect, clip;
> > +     struct iosys_map data_map;
> > +     size_t payload_len;
> > +     int width, height, lines_per_urb;
> > +     int idx, y;
> > +
> > +     /* So far, no way to send a batch of rects atomically is found */
> > +     if (!drm_atomic_helper_damage_merged(old_state, state, &current_r=
ect))
> > +             return;
>
> [Severity: Medium]
> As reported by Thomas Zimmermann on v6 [1], should
> trigger5_plane_atomic_update() iterate over individual damage rectangles
> with drm_atomic_helper_damage_iter_init() and
> drm_atomic_for_each_plane_damage() instead of calling
> drm_atomic_helper_damage_merged()?
>
> Merging disjoint damage clips into a single bounding box forces the drive=
r
> to convert and transmit the entire unchanged region between them over USB=
.
>
> > +
> > +     if (!drm_dev_enter(plane->dev, &idx))
> > +             return;
> > +
> > +     src_rect =3D drm_plane_state_src(state);
> > +
> > +     /* Match drm_atomic_helper_damage_iter_init() rounding. */
> > +     src_rect.x1 >>=3D 16;
> > +     src_rect.y1 >>=3D 16;
> > +     src_rect.x2 =3D (src_rect.x2 >> 16) + !!(src_rect.x2 & 0xffff);
> > +     src_rect.y2 =3D (src_rect.y2 >> 16) + !!(src_rect.y2 & 0xffff);
> > +
> > +     /* Clip merged damage to the new resolution. */
> > +     if (!drm_rect_intersect(&current_rect, &src_rect))
> > +             goto exit;
> > +
> > +     width =3D drm_rect_width(&current_rect);
> > +     height =3D drm_rect_height(&current_rect);
> > +     payload_len =3D array3_size(width, height, 3);
> > +     lines_per_urb =3D TRIGGER5_URB_BUF_SIZE / (width * 3);
> > +
> > +     if (drm_gem_fb_begin_cpu_access(state->fb, DMA_FROM_DEVICE) < 0)
> > +             goto exit;
> > +
> > +     transfer =3D trigger5_get_next_urb(trigger5);
> > +     if (IS_ERR(transfer))
> > +             goto exit_end_cpu_access;
> > +
> > +     header =3D transfer->urb->transfer_buffer;
> > +     header->magic =3D 0xfb;
> > +     header->length =3D 0x14;
> > +     /* flags 0: uncompressed 24-bit RGB888. */
> > +     header->counter =3D
> > +             cpu_to_le16((trigger5->frame_counter++) & 0xfff);
> > +     header->horizontal_offset =3D cpu_to_le16(current_rect.x1 - src_r=
ect.x1);
> > +     header->vertical_offset =3D cpu_to_le16(current_rect.y1 - src_rec=
t.y1);
> > +     header->width =3D cpu_to_le16(width);
> > +     header->height =3D cpu_to_le16(height);
> > +     header->payload_length =3D cpu_to_le32((u32)payload_len);
>
> [Severity: Medium]
> Should src_rect be derived from the clipped state->src (via
> drm_rect_fp_to_int(&src_rect, &state->src)) rather than the unclipped
> drm_plane_state_src(state)?
>
> When a plane scans out from a framebuffer larger than the active CRTC mod=
e,
> drm_atomic_helper_check_plane_state() clips state->src and state->dst to
> the CRTC dimensions while leaving state->src_{x,y,w,h} unclipped.  Using
> drm_plane_state_src(state) here (along with outward rounding of fractiona=
l
> fixed-point coordinates) fails to clip current_rect to the active mode,
> producing off-screen horizontal/vertical offsets and sending frame payloa=
ds
> larger than the CRTC mode and TRIGGER5_MAX_FRAME_SIZE.
Looks like due to shuffling some local git stuff around I missed this
patch, re-sending as v8.
> > +     header->flags =3D 0x1;
> > +     header->unknown1 =3D 0;
> > +     header->unknown2 =3D 0;
> > +     header->checksum =3D trigger5_bulk_header_checksum(header);
> > +
> > +     if (trigger5_submit_urb(transfer, sizeof(*header)))
> > +             goto exit_end_cpu_access;
> > +
> > +     clip =3D current_rect;
> > +     for (y =3D current_rect.y1; y < current_rect.y2; y +=3D lines_per=
_urb) {
> > +             clip.y1 =3D y;
> > +             clip.y2 =3D min(y + lines_per_urb, current_rect.y2);
> > +
> > +             transfer =3D trigger5_get_next_urb(trigger5);
> > +             if (IS_ERR(transfer))
> > +                     break;
> > +
> > +             iosys_map_set_vaddr(&data_map, transfer->urb->transfer_bu=
ffer);
> > +             drm_fb_xrgb8888_to_rgb888(&data_map, NULL,
> > +                                       &shadow_plane_state->data[0],
> > +                                       state->fb, &clip,
> > +                                       &shadow_plane_state->fmtcnv_sta=
te);
> > +
> > +             if (trigger5_submit_urb(transfer,
> > +                                     width * 3 * drm_rect_height(&clip=
)))
> > +                     break;
> > +     }
>
> [Severity: Medium]
> What happens to the bulk stream framing if trigger5_submit_urb() fails on=
 a
> scanline chunk after the trigger5_bulk_header URB has already been
> submitted?
>
> Unlike trigger5_urb_complete() and trigger5_get_next_urb(),
> trigger5_submit_urb() does not call trigger5_reset() on error.  Breaking
> out of this loop after submitting fewer than payload_len bytes leaves the
> device waiting for the remaining bytes of the aborted frame, so the next
> frame's trigger5_bulk_header and pixels will be misinterpreted as payload
> data.
>
> [ ... ]
>
> > +     ret =3D trigger5_alloc_urbs(trigger5);
> > +     if (ret)
> > +             goto err_free_urbs;
> > +
> > +     drm_mode_config_reset(dev);
> > +
> > +     usb_set_intfdata(interface, trigger5);
>
> [Severity: Medium]
> Should trigger5_usb_probe() call drm_mode_config_create_initial_state(dev=
)
> and unwind to err_free_urbs on failure instead of calling
> drm_mode_config_reset(dev)?
>
> Because the plane, CRTC, and connector use .atomic_create_state callbacks=
,
> drm_mode_config_reset() silently discards -ENOMEM if state allocation fai=
ls
> and leaves the object's ->state pointer NULL, which can cause NULL pointe=
r
> dereferences or permanent atomic commit failures after the DRM device is
> registered.
Rolling this fix this into v8 as well.
> [1] https://lore.kernel.org/r/55c2f09b-71b7-4aba-8f87-58f98aaf9e13@suse.d=
e
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130144114.91=
0972-1-hjf3108@gmail.com?part=3D1
