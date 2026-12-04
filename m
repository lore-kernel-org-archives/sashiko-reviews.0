Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393112;
	b=fX75m/WXYY5bIIubrQCQ9MMJZB9fSZ9SIS+7VftwwSEDilIdexqWcHTbwF8P+rq0YIbu
	 NkL7l9j6gCh5ISqa1zJThV80sxt5/Y7ZJfLn06iB+UeiWrRUIlBMYHe55+4gxZ7pX63U5
	 vp8LPwyqsXRwGAral9mxRYx9t5Nlc3ggrpH8kYziXU7N/LGe5tYZeiLRoiF7Wd442ATAd
	 Io+pQUGmFv+RPZHOesSH5xtFv7Bvr56R2iMDcNNLIipMaQTr+1AWcUgBCWHDLmowZ2j1O
	 wbVjPOtsYtYBmwfa69kGOdMPc8WSH6QhaFFBIFUctP6LNR+uPGP7Z/3DwvdUI8f73ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
	b=awDhZ3qpw43YgpMSldRSkmWkmX1lDyDFrSy2l23fD/Hmrl75O/ixnthqvE9OZlrXCrnA
	 4DTPnQ4aipFGiWnUrEyxF8vCN808V0pxUk9bU6kDkYgY6m/Gu8RFlfNynrQQ3K7ZnXMyh
	 Uw3LZ3hkTRUt0mC7tLPjfQphCcMtWnAVqLf2z7suq59vzZeLopNj907gwPjUgk12dUtYw
	 LJSRO1V4mG+5AOCynSJ/qeMksAPn5OeddTr32CNjvr3ESuBh1ADWEDCVkSmz11cyabu9s
	 Yg/oUHVkAPn8oHubdlCALd/NbCGlVWza6OztZo1bgwqXGSIeZfqInizUG/wVNUqle7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fepXcBnS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9A5606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 14:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fepXcBnS
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c525857cddcso157629566b.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 06:05:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796393111; cv=none;
        d=google.com; s=arc-20260327;
        b=geRmliyamEqJC7G5M2QuXCnSXP68C2GSdSk1JibHpirBCU0OkxDNJljMgYOECOqh8v
         fPrZXf3BN1drweEhJVoIN8huH/6gIhdju3PJtK9NIMVwzYJ8OxkdXFDxd1eLFXVcBALz
         fbgDTC/sj/j3TXqSfG9E/nkLGtmwhT0ZfSLGuuGverUGOBlOIH7nRKGh6SxkOSJFJIFA
         JwGUVqDrE69LHPFDJgT3R0dk7yz4uYoyDk3sIlL6S82vhPGApFQqaGVo4ZIinE54/5yA
         5aHGEMsYTt6hNl+ZStYLdSS4e0+p+0aXtTCf5N36wubX3JUZCPHD4vdG9jLtKLBn0Lmd
         s3mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
        fh=dIa14mo0ctjVOsnc3EfAo/LUMQYyxk9Ancum/yTKJik=;
        b=XcJM8Q5us889SXAjK9qdwOW8ZmIMUvHM5GHvDhU4g/sN6eOwr4rlhwrXY2UXNopRXp
         Jdu4v95NsZ2GMphyabuxq0La9uca1dCh3Im8XKh4xNWm/vZpA2uyEPOHtOObEH4l/H4R
         g5DyP+uK7Qois5kVRCsXWg0VZEU1FB1fQvS7X2hwdhgr46baAPE6m1J92yQYrrhKSruL
         WyDRi4Wff9pLepwMXKMzI1hyQ5hTtgbsyLVO84O2SnRLHZgBLA6PWw/Oee/uGsZ4oMmz
         4i14uWURduzHnXQB3K9Xxgl1wpZVtny4sFlVX6jl4T7+0rr4DHVPS/MZLUX9CAvNdfST
         XfCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393111; x=1796997911; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
        b=fepXcBnSu2upfKLTyEsRlps7qAskNkzlnJi6uqFMEgfFEUQm9k4oLX5gOS8l2LXQ5v
         gedCfdsxHxFLzy2hXlUADtVpbQw+15XgDkhMF+/AVUZwcnUZIZe79RNjS7dwEMZ5I86Y
         zgiNTmpNTj+StE6+rZcR8q6b/0k21CBAYHXdmzG+fqSQNbKAM+kqcaItdlCzHRGZAc7W
         4O51Pk8mfCMTKvUFDciZB9fLp1fKqPZl63pgF3xj24rgqiBXdUvDmtBmo0oXBGXaopSW
         Yepkx9hYIHwKTFhAHOQt/I3ufvdeaK4EJ4W+VRhU4GAeF+14XoK+xYd++G+4WtQAZbR3
         vdug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393111; x=1796997911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
        b=z4w1GXewTLCnCbRxYpiHYRU9pFi8RiQz/dPtJB/+DGr3N2Svxy287dmlQQU9UhBjAj
         wOOV7p4x5JP+DUQR0tTbiGQfyGM3Qkkspju9SsEEOdg/amZ9kznB5/r3kmbzfpcgVcaR
         9VflHq+THYtzID/AzsV+e05/GoJ5LZcvsWWpPLOB7pBx8GwhG30FEnRqwDb73cLpzu88
         i/k18BxCVyUn5KWOngIXLecGb406UvSfkMqEcGk3spFXpQs8/ZZT2XZIWxepUxPS6Btb
         UAiY/MtQihyCM7bMrJhXPdsWAf4WlNiHmOUSpXEFz+S3CNT31/jVCSMQi+0USWfJMgc/
         EFYQ==
X-Gm-Message-State: APuU4Z/tikBiQ/nR8Qlb0+H72IYC9WK8cBEleG20xkdWI/cu4VoJhadI
	J5sYv46WPMv1k0QfVJKZlMin4oJl1g51FmS1j5SWNGLj0adRX/MryFCyiEJKRX20TjpT8lODKps
	qgPNsI58h/dyq24GpFKstTNKCOOa07p4cxoUJ
X-Gm-Gg: AZFdTZdxuNGJeqGQTxS5tgRB5w8n8GRgBCtK46SL9UvQQzHuGis4aoA8f3qXXdE/QKi
	yV1ru5pnGXaWCxW5/0+M/Jk+6w8kzfKslfowW/vZ+gZQ5A6cEEURJF98W/cW0IfH2JKpgNV8vJ8
	ERQA9y4GQpaRTU1B4DmPFhYJmnoTrQaE0q625uotBFLSWw/tV2lVQqixARJon7kdjhr9P6uNsVW
	0H7gzH1M9ukbe9uw4bGEVaPHXv9b/ggdO3Y5AKb9oLDZoXLq1V73c1cuVXNdkpjUZh4MEG3cOwC
	OKWvpiw9qO9WubGiz3gT+l2rNYvwKfV53mngNrYhIei3C8dx/ORYQIBlvBWC+tAfEe0T2M4jAS5
	EVV0h3ZcQ6hi+q0PraylFlAHutzhGPwGIgPM=
X-Received: by 2002:a17:906:ba97:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c5262489860mr157391166b.11.1796393110359; Fri, 04 Dec 2026
 06:05:10 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204133429.247377-1-yamane07ynct@gmail.com> <sashiko-outbox-249903@kernel.org>
In-Reply-To: <sashiko-outbox-249903@kernel.org>
From: Daisuke Yamane <yamane07ynct@gmail.com>
Date: Fri, 4 Dec 2026 23:04:31 +0900
X-Gm-Features: Aa3M54pdHbiHtogP_kU4qGWJmV3RZkHYTWO5hZFxAMgoJK6z32nyNG4YnajM5lM
Message-ID: <CAHZ3=rqmYyCu7uT3dxiE2jKZHUrebL6h6Qni=Lchzn-Rp50cOg@mail.gmail.com>
Subject: Re: [PATCH] ALSA: usb-audio: Skip packet header in Yamaha ZG02
 capture stream
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Takashi Iwai <tiwai@suse.com>, 
	Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=884=E6=97=A5(=E9=87=91) 22:52 <sashiko-bot@kernel.org=
>:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ALSA: usb-audio: OOB read in retire_capture_urb() with
>   pkt_offset_adj
> --
>
> commit 4f42e1ac4fec821d619625b40ff2e9b8d0f517f2
> Author: Daisuke Yamane <yamane07ynct@gmail.com>
>
> ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream
>
> This commit adds snd_usb_set_pkt_offset_quirk() and calls it on every
> snd_usb_pcm_prepare() to set subs->pkt_offset_adj =3D 8 for Yamaha ZG02
> capture streams, skipping the 8-byte header at the start of each
> isochronous packet.
>
> > diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> > index 0694c02558fea..ab149b22778fb 100644
> > --- a/sound/usb/quirks.c
> > +++ b/sound/usb/quirks.c
> > @@ -2138,6 +2138,23 @@ void snd_usb_set_format_quirk(struct snd_usb_sub=
stream *subs,
> >       }
> >  }
> >
> > +/*
> > + * Called on every prepare. snd_usb_set_format_quirk() runs only when =
the
> > + * data endpoint is newly prepared, which is not the case for a captur=
e
> > + * endpoint that a running playback stream already prepared as its
> > + * implicit feedback source.
> > + */
> > +void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
> > +{
> > +     switch (subs->stream->chip->usb_id) {
> > +     case USB_ID(0x0499, 0x1516): /* Yamaha ZG02 */
> > +             /* capture packets: [u32 seq][u32 len] frames [u32 seq] *=
/
> > +             if (subs->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> > +                     subs->pkt_offset_adj =3D 8;
> > +             break;
> > +     }
> > +}
>
> [Severity: Medium]
> Can setting subs->pkt_offset_adj =3D 8 cause an out-of-bounds read past
> urb->transfer_buffer in retire_capture_urb()?
>
> retire_capture_urb() advances cp by subs->pkt_offset_adj, but unlike
> subs->stream_offset_adj, it never checks that bytes >=3D subs->pkt_offset=
_adj
> or subtracts subs->pkt_offset_adj from bytes before computing frames and
> copying into runtime->dma_area:
>
> sound/usb/pcm.c:retire_capture_urb() {
>         ...
>         cp =3D (unsigned char *)urb->transfer_buffer + urb->iso_frame_des=
c[i].offset + subs->pkt_offset_adj;
>         ...
>         bytes =3D urb->iso_frame_desc[i].actual_length;
>         if (unlikely(bytes > urb->iso_frame_desc[i].length)) {
>                 ...
>                 continue;
>         }
>         ...
>         frames =3D bytes / stride;
>         if (!subs->txfr_quirk)
>                 bytes =3D frames * stride;
>         ...
>         memcpy(runtime->dma_area + oldptr, cp, bytes);
> }
>
> data_ep_set_params() allocates urb->transfer_buffer to maxsize * u->packe=
ts
> with no trailing padding, and prepare_inbound_urb() packs the packets
> back-to-back.
>
> On the last packet, a full-length transfer where (actual_length / stride)=
 *
> stride + 8 > length (such as 144 bytes with stride 16) causes memcpy() to
> read up to 8 bytes past urb->transfer_buffer, which can fault or copy
> adjacent memory into runtime->dma_area.

This cannot happen with the ZG02 itself. Its capture endpoint (EP 0x81)
has wMaxPacketSize 124, which is below the 144 bytes that
data_ep_set_params() computes from freqmax, so each packet slot is 124
bytes. The largest copy is then 124 / 16 * 16 =3D 112 bytes starting at
offset 8, ending at byte 120 of the slot, and longer packets are
dropped by the actual_length > length check.

A device that claims 0499:1516 with a larger wMaxPacketSize could
trigger it, and the same applies in principle to the existing
pkt_offset_adj quirk for the E-mu devices. If you prefer, I can send a
v2 that subtracts pkt_offset_adj from bytes in retire_capture_urb() and
drops packets that are not longer than the offset; the ZG02 frame
counts stay the same ((108 - 8) / 16 =3D 6, (124 - 8) / 16 =3D 7).





>
> Dropping packets with bytes <=3D subs->pkt_offset_adj and subtracting
> subs->pkt_offset_adj from bytes before computing frames in
> retire_capture_urb() would prevent the over-read while keeping ZG02 frame
> counts unchanged ((108 - 8) / 16 =3D 6, (124 - 8) / 16 =3D 7).
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204133429.24=
7377-1-yamane07ynct@gmail.com?part=3D1
