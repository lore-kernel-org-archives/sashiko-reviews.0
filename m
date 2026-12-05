Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796511116;
	b=cPGoUWw2KVFIG7/qsWCpnKLixzjZ1gyDVwv3LhwvGi89ZJqgbYoZrn1P1fF2poVztSsW
	 Kkdz9Jir8x5dw3hIPBR40l3AWdWRu1EuHyluGIhmIUERohsHzV3PDYGcv6JjtFJU6QCEq
	 z9LpTsW7BrCZRWwxThRpR40nE1W3RGvuXXA2rFbt5OxmYNZqJhe5UIR8iGe7SoBQsWkfr
	 XrXAW/aesHVsTCwbJe6kVX2LOOvtzsLa2dnlSrIz3qP51+A5dXdy4+5a6lKbr0hQnWgPZ
	 CpRdIN3wQHx9Q0/oTAx6JaOcE9kICQTpIEUhQQyyn7X40upJ2cRHihfNvx2pp8bt8ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
	b=GdP5F0tj2hUWjPIfAGkOy171Mu5mU4KTeJy9PsQfJKK+bB6ehxSPcTEnia5rjz5jMUBG
	 AdMqEZrum1fZ0ojrrNsM5YBKGb+tkZJMIKGyayFyHEE/MAOzWZgKA48Gy3cbS1fAmlrwg
	 eIUR1Tk5J4pB7i+zj4DIFaezSFJNhWi1zsABtKmNJMn4K4xAtqCyyYxnHRD89MvylMV7W
	 XA8xSETIKh92xixtG5/7iSHmU1Vc4moEfhQhptI++RTRd7AHBIJRoXIb32h83lOwHcfFP
	 KeE+x7FTq0dQkjFMK9CaWFKDsvkFaoKhNVntvI5MolOR0ZI/lk0wRbKi//vG3HzEzvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpUfzbn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A448A606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 22:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A448A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpUfzbn5
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5235be7be9so323738966b.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 14:51:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796511114; cv=none;
        d=google.com; s=arc-20260327;
        b=OdsUiKfNga/rJRg5YhIKCekL4MRNN0Y49eDubDMpMRozDAiO1EPS3KChV74v+Ovd+0
         LWe320XTZcK8IKrAZpvWQIujzak08uNQ4fmBWG5faCPu4j9FD1RZcKK9GDMNNOAf28i2
         HH/+DPncajLK3H6sW1mF8mDPJlNPzWFlP0QVa0sc07Kuec6UNFtxHPtNm50a1hxgTGhP
         eZquWDAT91TvZy+jN/Rn42WxZ2+ulVuv6tkuQYykIlb2Br4OCqfhTyVd1De/3/RzSbNw
         NXirNmTsvbfyMeBDDjmfAobb3fzty+FGgup8HsikQiPwdvZTC8GaM0/4Ymqp0C/xvd8n
         x3vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
        fh=5iXVEHHDH86mF2BXCtEA7g0OiRK3FBX+CrY7RnGePjI=;
        b=T5fc9z5c7FvYINISIogGhSQej2NQUWYf1wJVXIghyrkuM/Oxa+Tbdrz/dhgxgDjfLc
         X+trlZwVA5eOzL29QBmSr3tCM43t5T4nteiItdxnCwMEvEyiEdxbQ6/MWkBFnVgOHqFx
         1IyXHVNW9DAoYWCZ78jUAluCQm3a7+KK+X3mjKSuTv+zIM4VJcoG/GQNhO8SABHbn01T
         RDVFnFzefPCbKHEjCNtmz0DJJJQ3kzp0cP4RwG0POltnTKz8dsUgP8yNTEV9R7SHUz78
         MiixfQFGTCJ17kKH6LEUcHNEvr1LGYv/xRFiPQYiSZS0v1KQECpSvnpkX/j3qUXfk8rF
         nXgg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796511114; x=1797115914; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
        b=VpUfzbn5KLtgw9P+ywGfgHlKvTJjhd0NVQht3DPAJMrCk7zLZb25+Y/SsvKqQBACyL
         Gd3V4y+H8EbxTu1em9+amWG0MUIf0vt0nOHcX8SsScIFoncPer+tN0vC5y1zsaVHcuna
         BTeKhaHgtst9J0gu4IqjhIdDFHTJmYcGQlfyuX7SXSTppJx4lB7CYWJu6+XTFtJe8tK7
         rEQM5f/DZpHPM+vR9fl1vxIloW2q2/VBx0qpJdf05L+ewI0LpMuJXtVBRO5rQ18h7Ev5
         RXitYWmZ43NHx32ftBf/4VcQ5SaQ/25JPlA5LI56IRNwxiLNpOUu2gyr6LgRR/pwqBJV
         sZrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511114; x=1797115914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
        b=BdqGAq7e9T8cFuNbochKsbNVCPHG2HVOg5ETSH8HhG2rd5CkXXrtRMvK550yxVLh4B
         kAr3QW+dkKkPerQqYsCr0AutvMuJbLhmP21bLWwmcWdMcbdM+o+76zyNZScDNsAI68af
         iFuhHJw8cw5Y8yi9ImkHxcb1PoqpStHgm92vhkmSqsjHru2iTuIvVW6RAJeSB9HxEtOL
         obD5zKmhnbD1nGXCCvaswhZciiQd5sdeAL7sYf+JzfVfeMrPrVsmatGSbd29+GHkbFha
         LmjxJ/pZ5AkRCrNt8uPQe8Vsxup3aOFX8C/tYsp8E3fyIGBkQgXBz9MZc3Z8QEVI3iy0
         vWsg==
X-Gm-Message-State: APuU4Z+5hQKyCF6aBD5JoF+LepVak0Tnb87O2GUy1inmEaCz3e/k/Qn8
	00jTE+CloCpTsY9fYKUPxNAM12iY1EZ2/Airw7tS43NaBjzmRw4/6EwVVt5JTcaJq3nDVdjLDJO
	fsE/QkTQTUzqmKozsIMP0nPPB7HNXIRk=
X-Gm-Gg: AZFdTZdpnRz54BjBrb7DzZ2UyXkNJMYYWosxReY7JVFW0KSP/zbdVuLXMMW9fciVXcb
	nKsOmjGGzySmTLq0ghU0ZOnYypT/gctcQUaCcvGbfz3QQ8+r9OkSXYmcRfl6ARMjSf7Bdd6+DNK
	Vyh0lLYtUFbYLQUQHSm7EgSpSfIUwENB7tAmcKuC0ovcuY6zSI35gdUtoktg92Qew5xEWBtSyf3
	RIa+7Mp8rXB7eN2izGxYOKKno4kuO0Kskn86lIiI/+Ahz/pQaDJnLUjjMTplm3v48aAK/vjZlZD
	yFg06MHAKzgyq0+3/474crtqdS4+o096rCT9ZQ9nVOK5BWG/U3RtIasmORwrqO+LTP2xdMyWjs5
	K4Ek1XSGCsjQBqna9LFQClEIgmZufXvFvp362
X-Received: by 2002:a17:907:3e1a:b0:c52:4aa5:4fc6 with SMTP id
 a640c23a62f3a-c5261ecacb5mr372721066b.7.1796511113772; Sat, 05 Dec 2026
 14:51:53 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204133429.247377-1-yamane07ynct@gmail.com>
 <sashiko-outbox-249903@kernel.org> <CAHZ3=rqmYyCu7uT3dxiE2jKZHUrebL6h6Qni=Lchzn-Rp50cOg@mail.gmail.com>
 <871p7xt4ed.wl-tiwai@suse.de>
In-Reply-To: <871p7xt4ed.wl-tiwai@suse.de>
From: Daisuke Yamane <yamane07ynct@gmail.com>
Date: Sun, 6 Dec 2026 07:51:17 +0900
X-Gm-Features: Aa3M54p1EsXZbX6hl6_Be5nPQ6tI3Ft3p4sytsXMl07MikKlhx8hYgLJ2vLD-Rc
Message-ID: <CAHZ3=rrvk+5vsU8S_gaNGF=Ox-wWNBhi-RybLv-0VTJQtBUucQ@mail.gmail.com>
Subject: Re: [PATCH] ALSA: usb-audio: Skip packet header in Yamaha ZG02
 capture stream
To: Takashi Iwai <tiwai@suse.de>
Cc: sashiko-reviews@lists.linux.dev, linux-sound@vger.kernel.org, 
	Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=885=E6=97=A5(=E5=9C=9F) 21:42 Takashi Iwai <tiwai@sus=
e.de>:
>
> On Fri, 04 Dec 2026 15:04:31 +0100,
> Daisuke Yamane wrote:
> >
> > 2026=E5=B9=B412=E6=9C=884=E6=97=A5(=E9=87=91) 22:52 <sashiko-bot@kernel=
.org>:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] ALSA: usb-audio: OOB read in retire_capture_urb() with
> > >   pkt_offset_adj
> > > --
> > >
> > > commit 4f42e1ac4fec821d619625b40ff2e9b8d0f517f2
> > > Author: Daisuke Yamane <yamane07ynct@gmail.com>
> > >
> > > ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream
> > >
> > > This commit adds snd_usb_set_pkt_offset_quirk() and calls it on every
> > > snd_usb_pcm_prepare() to set subs->pkt_offset_adj =3D 8 for Yamaha ZG=
02
> > > capture streams, skipping the 8-byte header at the start of each
> > > isochronous packet.
> > >
> > > > diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> > > > index 0694c02558fea..ab149b22778fb 100644
> > > > --- a/sound/usb/quirks.c
> > > > +++ b/sound/usb/quirks.c
> > > > @@ -2138,6 +2138,23 @@ void snd_usb_set_format_quirk(struct snd_usb=
_substream *subs,
> > > >       }
> > > >  }
> > > >
> > > > +/*
> > > > + * Called on every prepare. snd_usb_set_format_quirk() runs only w=
hen the
> > > > + * data endpoint is newly prepared, which is not the case for a ca=
pture
> > > > + * endpoint that a running playback stream already prepared as its
> > > > + * implicit feedback source.
> > > > + */
> > > > +void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
> > > > +{
> > > > +     switch (subs->stream->chip->usb_id) {
> > > > +     case USB_ID(0x0499, 0x1516): /* Yamaha ZG02 */
> > > > +             /* capture packets: [u32 seq][u32 len] frames [u32 se=
q] */
> > > > +             if (subs->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> > > > +                     subs->pkt_offset_adj =3D 8;
> > > > +             break;
> > > > +     }
> > > > +}
> > >
> > > [Severity: Medium]
> > > Can setting subs->pkt_offset_adj =3D 8 cause an out-of-bounds read pa=
st
> > > urb->transfer_buffer in retire_capture_urb()?
> > >
> > > retire_capture_urb() advances cp by subs->pkt_offset_adj, but unlike
> > > subs->stream_offset_adj, it never checks that bytes >=3D subs->pkt_of=
fset_adj
> > > or subtracts subs->pkt_offset_adj from bytes before computing frames =
and
> > > copying into runtime->dma_area:
> > >
> > > sound/usb/pcm.c:retire_capture_urb() {
> > >         ...
> > >         cp =3D (unsigned char *)urb->transfer_buffer + urb->iso_frame=
_desc[i].offset + subs->pkt_offset_adj;
> > >         ...
> > >         bytes =3D urb->iso_frame_desc[i].actual_length;
> > >         if (unlikely(bytes > urb->iso_frame_desc[i].length)) {
> > >                 ...
> > >                 continue;
> > >         }
> > >         ...
> > >         frames =3D bytes / stride;
> > >         if (!subs->txfr_quirk)
> > >                 bytes =3D frames * stride;
> > >         ...
> > >         memcpy(runtime->dma_area + oldptr, cp, bytes);
> > > }
> > >
> > > data_ep_set_params() allocates urb->transfer_buffer to maxsize * u->p=
ackets
> > > with no trailing padding, and prepare_inbound_urb() packs the packets
> > > back-to-back.
> > >
> > > On the last packet, a full-length transfer where (actual_length / str=
ide) *
> > > stride + 8 > length (such as 144 bytes with stride 16) causes memcpy(=
) to
> > > read up to 8 bytes past urb->transfer_buffer, which can fault or copy
> > > adjacent memory into runtime->dma_area.
> >
> > This cannot happen with the ZG02 itself. Its capture endpoint (EP 0x81)
> > has wMaxPacketSize 124, which is below the 144 bytes that
> > data_ep_set_params() computes from freqmax, so each packet slot is 124
> > bytes. The largest copy is then 124 / 16 * 16 =3D 112 bytes starting at
> > offset 8, ending at byte 120 of the slot, and longer packets are
> > dropped by the actual_length > length check.
>
> In the case of a USB device, a malformed device descriptor can be
> passed easily.  That is, you cannot assume such a safety just
> depending on the device ID in general, unfortunately.
>

Understood, thanks. Looking at it again, the overread is not specific
to the ZG02: retire_capture_urb() advances cp by pkt_offset_adj but
still takes the frame count from the full actual_length, so the
existing E-mu quirk (pkt_offset_adj =3D 4 at 176.4/192 kHz) has the same
problem with a malformed packet.

So I plan to send v2 as a two-patch series: first a fix in
retire_capture_urb() that subtracts pkt_offset_adj from the byte count
(as is done for stream_offset_adj), then the ZG02 patch on top of it.
Please let me know if you would rather have it handled differently,
e.g. folded into a single patch.

>
> thanks,
>
> Takashi

Thanks,
Daisuke
