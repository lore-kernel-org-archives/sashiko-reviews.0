Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724799;
	b=F6qlMZJ4jAOWxmIOtIBstTtNtE6AR1v2lGHilG2o7b1SR8MbFjUZ6r1+nnAM2KVUHXyQ
	 0X8FGTWueR3oz2rIFTQbnb4CQoluR2bpZ7oec6aPGU4T/yrSF46uHtySZKH1lXfGwddWR
	 4K41YxGkGC5K7RKrwkwEmbL+qwKyM/5huY+fgRHugM0LLueR27gIgJyM9gUyXJrbFzYpI
	 tBqUG1gv6+vJ6x4dFzUHspplfBhW4YX7nf+96KpcZypZqA+P3i7/9i5X7z1bthliP2/y3
	 XOl12lcqLgfrXyJwp7aypv4md59PDQQACoHpBBPFOPebvsayxfytjjfbzd/kw+BwkCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
	b=laFKDPy+0uiOf3GkpX4rP+V73+f8vaqQGrvQFwkeMljmxePQm89EDLw3J8l/NuL0fPbE
	 o6+rbkg4EC8poLcOscLu5NUEmxpqdwN5JwD5KvW3sEdsPgc4Cu/T0HzrDmA0Umnkad5E7
	 GIPu7KCCDesZvsO9as2hnMKMXFeLFcaJDNwYhKVBPmULXWpZ7mK8DT6QarfK+Oo1Rs3OQ
	 579OKDkSSUJkUBGtzzghDA7KyQOPLzmBveWAL9X5Tun0wlFYXyY1tMmSTqN4qgu7/tP0S
	 KXMqDl6+SvJg/Ql7+n1F47WGgnR94Q1Udj04Q/72YZMMD+H4SHtggj1gvptfBLOtrQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PSA7Isin;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5B9606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 10:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PSA7Isin
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso6230015e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 02:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796724797; x=1797329597; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
        b=PSA7Isinc383HkM8P0QQZaz+q62Z18WVzdaCaMdinTyaPinxv38qtqVpc9efHMbvhV
         axZ6g/I3t8DbZSDnZBohJyuso6zQ12na8EE673wJ60/FcOLTPZrJo45utsG7xa28S3Jx
         f5vYbbtDTyz8kwcQp9W4lBesxH40ZYaRT2gHlFMYqQbzsSh4JLQPVAyYfYAwriQPyLC/
         Zk+5ldNPp6CMTR8uKH9DynERq/IhIT8QEw+J0aDg4vznHViuVm4tpHxkBZMMGUD1FWqt
         AeCXkH1KMhUM+ibRE/KCMiBIjs3lrZrFVau09cl7IqphqCG5eReUI48e/dzUvKt06cW7
         bEww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724797; x=1797329597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
        b=e2QGzjwU6iPCOf4bYBG0QVIpjbYMWhjRIn85ZIGXrQf04OXE88XgzR+bfzUGRPLvby
         tCQMxDY0FC0leenzMEAkf5IRD23ZRYBg1mjMXMqbSrChH922qsF1qomourvz5w5oUF0x
         gExSXbjhlW2wEn1ehVNU7TG7QyhL+jQThhTvyPclcTmPAFSngW63rNZCyoImZ/Yh3Ypv
         537pVCpds7uikOKrEUawlQI8Qf0juICl0q46aX5r2wz6QAVLmhjfpGKvvuawEE1VqhSu
         8PJFSgPk1oloQYicSe1tMGs9bmk2YQFlUzra34ACPePlFzaH3pmxZgv9YwgkNQuPZQFc
         Gasw==
X-Forwarded-Encrypted: i=1; AL+hErGYuEumjCwHJXiPMKyFSvjpArWFxGrs2EOLewfn8phd8A599uEa17CftK8WfMd8W5xJnoGqVNTF9mzbg/BKNMk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8BxlTcjVxfTIwbRTWq2dVI2s6359wvd+JFPz1UWfyzo7Uztphd
	lP8EPWXUt0pJOt0nhgyMpwB31qA9zc/JmYdWCtAI94tk7mnS0fpVzbJ4mDDgbzUssu4=
X-Gm-Gg: AZFdTZcliZSSM6GT+Rn2ugnUulVcQkYt1tyQNcNYieBRHQsjI9ZGYHz186rKj2SFUH+
	n+2cZ7V6UoQ2mlvM38SvfR4xVCFI/Ssl87/a/WP0dg28BeZvsQBC2ANjmvdxrax0g/k3Q0Tu4AD
	rKBDFKGjc84frBb0wtkAFDawLgm00GoYSzIuUSbJGL9NhQ8lXMSXZqkEQkY2NA0FwDdRUwu0IUy
	Andw0t7nPHeel2RYDgj8Z4AEEQ5M3l0jb7aLEZ9k3GVPmi92wvWgHg87BKYtipIqiVVfFLWBlya
	XXJ45aTyrR/hemZxmshMPrgcATQfTGVnb3v3QZA1j5+jkSv4E8VIlHzarJMTkKWjYHrIV/MX4Dd
	+pIFXMSa+bq4dpv90691alsWaJ0UyTNOb5FiYMfsugBNlBfqC5/bk+iID7aXzQK/0XhygtNepe5
	6jwY2TgYGwiXxG4syAEF9NQsjpwCOQgAnMOYWB+bY7Jml+m7WRq72K+BOokQtJesh0DJJ5Gl8Yv
	wsuRTquk3RYJYe6zZkhrzwtx0CdOJ58RVbTLUyigWR25yXr6yquq/wiFmwp2274gjRAZ/y0LNtl
	fRdJyy+dr1qDy4YwQxVq947dxNzYIVGkr0akVLe63qXtpN0MWZHPeKRb84QUCZ7sSiBwSNGWPNw
	7Kqu1bewQKrWDRg==
X-Received: by 2002:a05:600c:6612:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bc06bc3956mr42698645e9.12.1796724796894;
        Tue, 08 Dec 2026 02:13:16 -0800 (PST)
Received: from ?IPV6:2001:a61:137e:e901:6a99:fef6:17d:44ba? ([2001:a61:137e:e901:6a99:fef6:17d:44ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm50285115e9.3.2026.12.08.02.13.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:13:16 -0800 (PST)
Message-ID: <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
Date: Tue, 8 Dec 2026 11:13:16 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Mateusz Sikora <ms1qaz@gmail.com>, sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
References: <20261206001844.14858-1-ms1qaz@gmail.com>
 <20261206001844.14858-3-ms1qaz@gmail.com> <sashiko-outbox-252017@kernel.org>
 <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 06.12.26 11:23, Mateusz Sikora wrote:

> I haven't measured EHCI or OHCI yet. I'll see if I can get an older
> board with both running and check the 64 ms estimate there. cdc-acm
> poisons its 16 read urbs one at a time in the same way on close and
> suspend.

Yes, and that is inefficient. At the time that was written,
the modern methods were not as readily available.

> The last row is usb_serial_generic_close() calling usb_unlink_urb() on
> every read urb before the usb_kill_urb() loop. If you think it's worth
> it, I can add that as a separate patch in v2 and do the same before
> the usb_poison_urb() loop used on suspend.
If you really want to do this efficiently, use three passes

1. usb_block_urb() on everything
2. usb_unlink_urb() on everything
3. usb_kill_urb() on everything

I would very much welcome if you could centralize this
in usbcore so that we can share the code.

	Regards
		Oliver

