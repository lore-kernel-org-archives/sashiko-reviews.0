Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552557;
	b=jr07q3ynoxrgeH/CooHYCeRdc4FlWDYhEYNcezMivTEcQtKRbYU3ctmO/MAB4ZORoZbs
	 8b0msiWsLtpt7DUu/EuEXQ8Qn6lhu3pKsyBfiOKTnl+gVYj75oBFpnhKHdwEYP6Kla5XJ
	 hm5NZJHbF7vxpLXPKnuaYOOfUYnXqe8Ve6AlmhLllZ+0+Fl/FuvmP0ud0XlPnQkx5sMS5
	 TvGMCsX1WTDRGhohpdhVQx5GWI2C99wucGbQlsUDXmbT5HzXSJC92nS4HfuqxIKVEKfew
	 yW+1kmkZBaMchSOYRDdX3vWL6eXMVl/+ThHm/STwoFRbce4HN6jHn27wixXsB4Lo/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552557;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=V0tw+4Wy0dxsvuPbUvoCEcxR7chLCMpOjNjs2LabGcs=;
	b=Nti5qsAN7z9cTzV54cdWJGHayqaNQCB+7KY/Sju9zz+vCuOXLZ3JauDG/1DZB3FfHyUI
	 3NVT65Di9Ps8PfWEjh9T8RqSSOYLCNmiuH2J2P6etIrmFby4hBSBHzN87gfkxeUJAWk/y
	 wq4eWypHCzKv6LROi9tpoitYYSIt99GmE5SCaDYAgfngFfIQDvD+cZaJ36+66uKdV9LNb
	 mUsYX8tnjVc3V3JZLB7xwesU0MGtUZU2gpOBQ+xdMXtTJSQnh7DGAPONONd1rlxuRchU+
	 TrIMAvIRRIJ/e+2qUyetWGW0xSez59GaPuuOu96CNP6NGlbWYhle07OlFg1DGdHsUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z6OhvKSP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5C4kRotd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eladOHlU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="ro4J/puy";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD092606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD092606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z6OhvKSP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5C4kRotd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eladOHlU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ro4J/puy
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DEC945C7BC;
	Sun,  6 Dec 2026 10:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796552549; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V0tw+4Wy0dxsvuPbUvoCEcxR7chLCMpOjNjs2LabGcs=;
	b=z6OhvKSPhzzIDh3sblZjKznXwHmBtW67ao9bAH2QaRkmMmCKEIO/u3HqCBWhFh5CC/JDa0
	c1iaNuPWAavwuFynstFz9QDCSHnO4ppG3hfDe9Fd91dGNSVNOaECAPqR0DlFxSjcU5wH5o
	Os+ctlj9fRJklCIFMf9GgzajWqnKeqw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796552549;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V0tw+4Wy0dxsvuPbUvoCEcxR7chLCMpOjNjs2LabGcs=;
	b=5C4kRotdzBbbRSF/JFAawOWiSxbDWArq28IucQXYTcSgjxwSeTxyCnq4z3KLi0ZMmmSg6+
	UeNeGC1EzcEIkEBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796552548; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V0tw+4Wy0dxsvuPbUvoCEcxR7chLCMpOjNjs2LabGcs=;
	b=eladOHlU3xWmWw8GhN3GGIv0NmG8TL0NdxOzu1mclHW1yDCLaBLDjEd1AF131JnW+gLhnA
	yyJlOxpP39wvo3HvdiUofuB4bc3asacv1MM4lAP58zypG9L4EOFyWYg4Z1fsvkKB9c1Qvj
	r7u7muioNordHa0zAQumuTVyNSfnx2s=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796552548;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V0tw+4Wy0dxsvuPbUvoCEcxR7chLCMpOjNjs2LabGcs=;
	b=ro4J/puyc1WIVI4DCYMb2SrJQH0HMvXnPZhQ2JCIyu0316qC3j3M4dltaBo1FGWhb32sAu
	sic/Rhj7sJFnQKBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7617A13510;
	Sun,  6 Dec 2026 10:22:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ENCgEmQ3FWvoUAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 10:22:28 +0000
Date: Sun, 06 Dec 2026 11:22:27 +0100
Message-ID: <87ik16so7w.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hsinyi Chien <suzu1dev@gmail.com>
Cc: sashiko-reviews@lists.linux.dev,
	linux-sound@vger.kernel.org,
	tiwai@suse.com
Subject: Re: [PATCH v2 1/2] ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
In-Reply-To: <CAOK8ZzC6JtaoZ1uaH+29Ypb4TUzgYZn51aqTA88ip2tbdoHdDA@mail.gmail.com>
References: <20261205213840.62481-1-suzu1dev@gmail.com>
	<20261205213840.62481-2-suzu1dev@gmail.com>
	<sashiko-outbox-251930@kernel.org>
	<CAOK8ZzC6JtaoZ1uaH+29Ypb4TUzgYZn51aqTA88ip2tbdoHdDA@mail.gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Sat, 05 Dec 2026 23:01:34 +0100,
Hsinyi Chien wrote:
> 
> > This fixes an omission from the commit that introduced spec->no_shutup_pins
> > and guarded the other shutup callbacks, leaving the headphone pin control
> > writes in alc225_shutup() unguarded. Should this include:
> >
> >   Fixes: c0ca5eced222 ("ALSA: hda/realtek - Reduce click noise on Dell Precision 5820 headphone")
> 
> I checked, and the history is as described. c0ca5eced222 added
> no_shutup_pins and guarded the write in alc282_shutup(),
> alc283_shutup(), alc256_shutup() and alc_default_shutup().
> alc225_shutup() already had both headphone pin control writes at
> that point, and that commit only changed its final call to
> alc_shutup_pins().
> 
> Before that commit, alc_fixup_no_shutup() replaced the whole shutup
> callback with an empty one. Machines with this fixup and a codec
> that uses alc225_shutup() did not clear the headphone pin control at
> all then. Patch 1 brings that part back.
> 
> I left the tag out of v2 because I had not checked the history.
> 
> Takashi, do you want the Fixes tag on patch 1? It would send the
> change to stable for machines I could not test. I can add it in a
> v3, or you can add it when applying, whichever you prefer.

Yes, it's good to have a Fixes tag.  Feel free to resubmit v3.


thanks,

Takashi
