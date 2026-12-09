Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826654;
	b=z58VS3VH5JUAy25cLNLZPYANcTP+z9je0cLejivQl4B6FhJv3DQK/qdPRQNFRO10yL4U
	 0Tu6KLga2gpDclyBCOj1Yb1Nm2G834TuVa3bwdnISDKAQCGw34B8JCOKy8SIxSkiqkMhB
	 DkG8CotYFHXGGzrHtoAtEqh5rJGusFYCNqiYJFMIz6lHiVG6ImI9IAMQN9T3IydlXQOTb
	 GhcTfReDR71D/ZSQIaCP//l4u3Pris67SXD1877kQkOiNexb3BZtNVvnitan49e+n+NJE
	 CmbbbskoCgxhLPBeIiuRezu3RY+2IJGA1CLwSylL9Tq0D0/pJsrKh39j8y+mUeN4Zcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=KEwNJE4HDrqa0utbGQB+u7KKX+esIebk9HY9tMdkrus=;
	b=5fyQxApzQX7XhXGTbDXz4G/zBhWxgDGW1D4nfn/lurFp9TBQ/34fvcGzmTmAVKGGTFds
	 +rECBtkQHSo3SNNXx7456hizOURJDmg3Ifhngq45v/ra7k7ymunvFzrQubi2xkuEaOZ7K
	 YVA0npUflHjyS8Gxm4EZuKu7PESNB4XV5wDvlGE4PfPxv/FrbBBfmb5jLxMl5ro/korCh
	 4Pi1kiKvKVRa+qU2y0MizQhNxuvV5hU5S8huFR8Jc2mXMc0WqXk3LIwg8zg2JNRJ3dQVb
	 FgUXidMr0G1GnMqeDFgQZgHukFz+I6meCgEizCX61ECLrLuqV8j3OSR1lGUeWupMEoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAeG5IZa;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A993A606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A993A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAeG5IZa
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso7044445e9.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 06:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826652; x=1797431452; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEwNJE4HDrqa0utbGQB+u7KKX+esIebk9HY9tMdkrus=;
        b=FAeG5IZaHiTW4QygygcXmVdrUSTTUmomdd4bUD9frY7Yx9zDl+Yz0MnnO0pRTmTPhV
         XJy4JGNdqwoiTz7JrpoBlFwilrQCktykTQEVncbUsC2b8tfIWXsnxhgwU8tLjm9lbxxy
         0m6ck0Mt/mGD049URtx3KK7rMzC63esTirpIIpqrWvZWUKQHQqg+ZrwsfIpIbNH+S6uE
         Bgw+rkaAlt7rj/YlEgsmUR7uDgvPV4J4nN0Zg+cCgiuaBXlY8r6uiZynxs2ZdzXYOSi/
         PyoXfTkwcIEEWmlEvb/oNq+PywcackIqkDSkuMGP7IxCZ9Zcl8XOAjIsh4dk8pMQLcIx
         KurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826652; x=1797431452;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KEwNJE4HDrqa0utbGQB+u7KKX+esIebk9HY9tMdkrus=;
        b=RNWgq7e4mSLpZlpedRj2JeOaPrZMdpMPAIhOKPt4fh710g9E8khaS31TvD1cOWxXOD
         rRbU47HCt11qBNQVN+gFg3cJPHOmv6F6i7+votaalFzGNV0TXP+VLX/3a1QNHDdh9fI3
         WDmrjBG0dbtws0bTSKkRlsPV08hKI5WTRCqLdqQvCUwaIUWjq2XLvzmMdZIN35M8Xggv
         t9kXjmdgkcUy33rX243laZgZA2sa5HEJkzqSlJkA0cUFd+rQGbzlvQs67IMvkyAG0fzH
         UPmx0toLLpcD12z0b7ImRnIXF0lVpJ4C4MQz0zr43IjhMMN/7eMQQik+4wZ3JmMFZC6b
         aaRA==
X-Gm-Message-State: APuU4Z/m2cA3058NTo8U5f2M0BZm5YxPUK5HhErQZRhTP5iW7B6kxUux
	YRrMCBMAKjZZ64/FXEGTyoqWHpmssPWEOTQYCbKlhr01W+dw7F6HGy+U3seHRlmkjtyNIg==
X-Gm-Gg: AZFdTZdo+KwMMA9KjfMEzvxRN85+tAiOJyQvrcxf79bGi6skvKliNS0dKa9KeylPAPR
	Yo9hP1ziD2IAt9XjWOTdjmuMNLjlRMOVAzarZ9iBqBNFnPT+S298R3ibTsngrECdOP5b0549vz9
	1aeZvEV380K+7LLoyymf6p/KBHRwali4CwOejDE+Nc/+tHEYNYp+YxaiHythg/UdeYMQvG1GMQI
	vZuudMlW/2jAAZ+xG7cU29Tvz5Bb9TfaNGbBSGxz4aPYV1T9ZVlIgXv2vdjIecaDaCJWdGFbtvH
	iILFP3aIr+xFLCWKOmS9HJH9PyTnUZAwWFAUVPhZIGtjggI6Ext33In+/qgOQwF4P5D6IOvk7z6
	hCU+CWfGQD/6rbwrC2ob3Pu0w3cgZRiK/HVWzHQ6Vuk6yXjp3tsaDQNprfvHUB1VOG1s02rxFLJ
	5QdbnyT0yA2xiijB1oMXNVe7B+fQVDgy+fCaJmKAGDl9lR0VH+xwGkTm6bHIFU5edvjBCTVUo9U
	NB0EXn5AFx6/rLDRXl5EUVf4PYEhE4ePs7v6UR+nWR8aXJTMPs5bLB+i2eEFUUaAfFufCQdN82p
	DCcaDNRCoj6RF8KprPZ9zFubRf/PNA4=
X-Received: by 2002:a05:600c:678b:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bc0ed52b31mr58273715e9.24.1796826651961;
        Wed, 09 Dec 2026 06:30:51 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm41699545e9.1.2026.12.09.06.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:30:51 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: sashiko-reviews@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
Date: Wed,  9 Dec 2026 15:30:45 +0100
Message-ID: <axll4-4dobqhO52H@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <075c22a1-a794-480f-9bbd-7c7e24b939cb@suse.de>
References: <20261209090712.478143-1-oaroraetimis@gmail.com> <sashiko-outbox-258397@kernel.org> <075c22a1-a794-480f-9bbd-7c7e24b939cb@suse.de>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hello,
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [High] drm/vkms: vkms_modeset_init() before drm_vblank_init() skips
> >    vblank reset
> 
> This can be fixed by moving drm_mode_config_reset() from [1] to right behind
> drm_vblank_init().  And keeping the _reset() independent from the pipeline
> setup is a good idea in general.
> 
> [1] https://elixir.bootlin.com/linux/v7.3.4/source/drivers/gpu/drm/vkms/vkms_output.c#L118
>
The skipped reset cannot trigger in vkms: drm_dev_register() runs after
drm_vblank_init(), so no userspace can reach DRM_IOCTL_WAIT_VBLANK before
dev->vblank exists; the array is zeroed, and the first
drm_crtc_vblank_on() ends in the same state either way (inmodeset and
refcount both end at 0, offdelay 5000 ms).

I will do the reset/modeset decoupling as a series instead of in this
patch. It is one of several such couplings across vkms.

Thanks,
Oarora Etimis
 GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)
