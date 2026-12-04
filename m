Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400510;
	b=QVYBLhHNniid04PUFnR3D9yG87MyAS1xikpOHo5/iPCunFZLYOp0WV0cixqXffXHEq57
	 /P7pwvcCJj0f4u3FJglBA1Sp6h9cSxofeUUmamyh9IyeaCeT7ZrXQkzotiX37NXvsfZE4
	 wP1298JwLc66Ed/Wq+wZcMOf84JFexEpCVVSlpqsq86G1Ko0tuatGjB+N2Q57OI0O/LhJ
	 HoKFawRLGBUoU5F72JjLsYNUqKJnE+o71IVH5gtW4qmYHCplNY0dfR/tESuljk3epmNjv
	 d6t6q8b+91LZ3H3rpEwC3M2GvGplMLzQMh9uTpdHsmw7HUdDhF7a0R5x8nz/vaa5YdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400510;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=5v0XzabQpq9ycS6nLOJB59+5Yd1on+oYx2nGUSsqXj0=;
	b=Ff/MXAtlNQce1bdffw54UCVWGMcFGsaW7YaBSfa3ydZsUZmjUFj7SahLlVX/GXUj5KVV
	 MYbYboyyB4MjJjcdS/Vxd3kYYh2QEXBetOg4sqrU5UoLathDts1UoEPg/NyJlTaFphztE
	 BL5bITTitSxdo0JGu3x4rdsfZDsLXmoccPSCBeO1XUKyddIOidFM+8SiFzxA4IxkcfhbR
	 /aIamw4WKjGL0L0q/gQcn9J8hwIXcB+UFQRz0K9P3ElI6Y6AXe6w1RSp3Kb8HPt2M8FUg
	 6wBLz4n8UU0Mzo84OMO0Hd//ON+96+qyxHn+T/M3qDKSjDdrDv/bk3SifbB3s3OYKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r2HXrxd3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9jeaYNiM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r2HXrxd3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9jeaYNiM;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE02606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r2HXrxd3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9jeaYNiM;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r2HXrxd3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9jeaYNiM
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6893D5CA86;
	Fri,  4 Dec 2026 16:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796400507; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5v0XzabQpq9ycS6nLOJB59+5Yd1on+oYx2nGUSsqXj0=;
	b=r2HXrxd3r4rR7aHZ76FUuTF7+v1iBszSG7qqaj/ms1rYxhkO4ZLv0PTeuTfpl+gQ7SgeLI
	y0+vbhiKrUdvysuYXx+Cv9xtc33l1kEj5mttuxn6iffAlw02If8C1CVFeiC6u+2E1JAy9u
	yA8WGgHzdtw0HpxCJkGbcoF/RFT+rF0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796400507;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5v0XzabQpq9ycS6nLOJB59+5Yd1on+oYx2nGUSsqXj0=;
	b=9jeaYNiMLwieww2yfBGrGvMGrJm8b/h+JTh9TzdRL8bxmP/gOGIBYbwxJhMCMmNdAfuQx6
	WzSp63eH3LYU4qDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796400507; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5v0XzabQpq9ycS6nLOJB59+5Yd1on+oYx2nGUSsqXj0=;
	b=r2HXrxd3r4rR7aHZ76FUuTF7+v1iBszSG7qqaj/ms1rYxhkO4ZLv0PTeuTfpl+gQ7SgeLI
	y0+vbhiKrUdvysuYXx+Cv9xtc33l1kEj5mttuxn6iffAlw02If8C1CVFeiC6u+2E1JAy9u
	yA8WGgHzdtw0HpxCJkGbcoF/RFT+rF0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796400507;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5v0XzabQpq9ycS6nLOJB59+5Yd1on+oYx2nGUSsqXj0=;
	b=9jeaYNiMLwieww2yfBGrGvMGrJm8b/h+JTh9TzdRL8bxmP/gOGIBYbwxJhMCMmNdAfuQx6
	WzSp63eH3LYU4qDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DCE471352B;
	Fri,  4 Dec 2026 16:08:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id g929K3rlEmuyKgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 16:08:26 +0000
Date: Fri, 04 Dec 2026 17:08:26 +0100
Message-ID: <871p7xt4ed.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Daisuke Yamane <yamane07ynct@gmail.com>
Cc: sashiko-reviews@lists.linux.dev,
	linux-sound@vger.kernel.org,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Subject: Re: [PATCH] ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream
In-Reply-To: <CAHZ3=rqmYyCu7uT3dxiE2jKZHUrebL6h6Qni=Lchzn-Rp50cOg@mail.gmail.com>
References: <20261204133429.247377-1-yamane07ynct@gmail.com>
	<sashiko-outbox-249903@kernel.org>
	<CAHZ3=rqmYyCu7uT3dxiE2jKZHUrebL6h6Qni=Lchzn-Rp50cOg@mail.gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=ISO-2022-JP
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Fri, 04 Dec 2026 15:04:31 +0100,
Daisuke Yamane wrote:
> 
> 2026年12月4日(金) 22:52 <sashiko-bot@kernel.org>:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] ALSA: usb-audio: OOB read in retire_capture_urb() with
> >   pkt_offset_adj
> > --
> >
> > commit 4f42e1ac4fec821d619625b40ff2e9b8d0f517f2
> > Author: Daisuke Yamane <yamane07ynct@gmail.com>
> >
> > ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream
> >
> > This commit adds snd_usb_set_pkt_offset_quirk() and calls it on every
> > snd_usb_pcm_prepare() to set subs->pkt_offset_adj = 8 for Yamaha ZG02
> > capture streams, skipping the 8-byte header at the start of each
> > isochronous packet.
> >
> > > diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> > > index 0694c02558fea..ab149b22778fb 100644
> > > --- a/sound/usb/quirks.c
> > > +++ b/sound/usb/quirks.c
> > > @@ -2138,6 +2138,23 @@ void snd_usb_set_format_quirk(struct snd_usb_substream *subs,
> > >       }
> > >  }
> > >
> > > +/*
> > > + * Called on every prepare. snd_usb_set_format_quirk() runs only when the
> > > + * data endpoint is newly prepared, which is not the case for a capture
> > > + * endpoint that a running playback stream already prepared as its
> > > + * implicit feedback source.
> > > + */
> > > +void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
> > > +{
> > > +     switch (subs->stream->chip->usb_id) {
> > > +     case USB_ID(0x0499, 0x1516): /* Yamaha ZG02 */
> > > +             /* capture packets: [u32 seq][u32 len] frames [u32 seq] */
> > > +             if (subs->direction == SNDRV_PCM_STREAM_CAPTURE)
> > > +                     subs->pkt_offset_adj = 8;
> > > +             break;
> > > +     }
> > > +}
> >
> > [Severity: Medium]
> > Can setting subs->pkt_offset_adj = 8 cause an out-of-bounds read past
> > urb->transfer_buffer in retire_capture_urb()?
> >
> > retire_capture_urb() advances cp by subs->pkt_offset_adj, but unlike
> > subs->stream_offset_adj, it never checks that bytes >= subs->pkt_offset_adj
> > or subtracts subs->pkt_offset_adj from bytes before computing frames and
> > copying into runtime->dma_area:
> >
> > sound/usb/pcm.c:retire_capture_urb() {
> >         ...
> >         cp = (unsigned char *)urb->transfer_buffer + urb->iso_frame_desc[i].offset + subs->pkt_offset_adj;
> >         ...
> >         bytes = urb->iso_frame_desc[i].actual_length;
> >         if (unlikely(bytes > urb->iso_frame_desc[i].length)) {
> >                 ...
> >                 continue;
> >         }
> >         ...
> >         frames = bytes / stride;
> >         if (!subs->txfr_quirk)
> >                 bytes = frames * stride;
> >         ...
> >         memcpy(runtime->dma_area + oldptr, cp, bytes);
> > }
> >
> > data_ep_set_params() allocates urb->transfer_buffer to maxsize * u->packets
> > with no trailing padding, and prepare_inbound_urb() packs the packets
> > back-to-back.
> >
> > On the last packet, a full-length transfer where (actual_length / stride) *
> > stride + 8 > length (such as 144 bytes with stride 16) causes memcpy() to
> > read up to 8 bytes past urb->transfer_buffer, which can fault or copy
> > adjacent memory into runtime->dma_area.
> 
> This cannot happen with the ZG02 itself. Its capture endpoint (EP 0x81)
> has wMaxPacketSize 124, which is below the 144 bytes that
> data_ep_set_params() computes from freqmax, so each packet slot is 124
> bytes. The largest copy is then 124 / 16 * 16 = 112 bytes starting at
> offset 8, ending at byte 120 of the slot, and longer packets are
> dropped by the actual_length > length check.

In the case of a USB device, a malformed device descriptor can be
passed easily.  That is, you cannot assume such a safety just
depending on the device ID in general, unfortunately.


thanks,

Takashi
