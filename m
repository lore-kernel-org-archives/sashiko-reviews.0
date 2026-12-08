Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728131;
	b=gBejKX544gh2zAB1dPVMShvrdsf+zcwQqoEakzwJSGKJPBWnC/bXeJkt7wMZHySJOOa3
	 WFTP3AQOoFmvmYWahTgX76/JUSR9qQBD20EKQveKOd0UJWSNc+3dG54rI/UUrR4xsTld0
	 p+BJF2mTPwuoc3DhM6M05rWrcRawcLQ/b9muIW8H5VwKuCiFNwjsu5pL81flaGIgFtUP4
	 2dTHB+KVy3NpUtmqPxosVMjl9erPPHTbMEOJBckMt8028lqa7ZweSiczwJdoXhW9N21G3
	 Z8bGeVaheNb1tZHTyRMiX4hi/jOIFhZgaBj97dLOkowrapYuOtROSsPO67CgzEllF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
	b=29FbWTMhoIkJ3toTQMhLsJtVAJgkVRFDfUVriPrS1ObQe91f/PjIRHgTFFL0CQietmep
	 NkN+zVJWagDUT7e96Jysa7UPNXItsykxH15jOsGQFN93f7WqvuWPafXjxECzGzo3BgL20
	 n7DtfrZK0Yp9TW+k6+TwkMtfShHFf+uFrP0mphbpUTRuS7bVNDHOWOPVwhyhC5lyDJRGR
	 alZ/46TUf8HbxN1Pq+vA2TNNNvnz06BtgX2oi1WnLTgBQBovLs9tjOetipeax5Oq5/u7A
	 DDdfTIi48dayoP6SgkAAoBdhSbNO5wpJlvnRxYXQ/zeXQZi+DIC9/2M50T9f9XSVG7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RKH5h3lg;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A004606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A004606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RKH5h3lg
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1987170f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 03:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796728130; x=1797332930; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
        b=RKH5h3lgg3t5zmKk1gE+WE8ZMmwUXOIDmt7cg/IEDJzz2CLy6Sk/hqDti5l2+8CQ8q
         kRAPhPMMuRIpf5/Q8E6tNLSDTKYKyv8CCxTnYsyYPATyRhy78bKZBQ5xn5f4sMeExpnV
         nP2VjpY51AqQEnWMEP+xEeV6Sf3kijOOeIMWb+e/JPmH6RAiKmTTaFA50FExgcgwYfqd
         ZHkZVAv6PIKTMprpJ5kqAskdkMEPrg7E6U3hiuB+OFtksvXNIJu5gYc/XDqpIB1XDehm
         W1tjDZbS8o5XG3QoaEZFYgvNUBqDHVdwD4710cKc0MqO+mjFbJ+CPZkHn/agFDXJEiQ6
         Vk6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728130; x=1797332930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
        b=RygOvBP6QYr42xmbmsPxq8evvBHCJv/IAEQZvs5TGsMZ2y/Je2fyytv6KHz0/dVXhu
         ixLA+bppJqQD121GmZa9FZ4BIHgTViQDBA6y3UmtwY04GhiPV8pyTGyCMN8SUvZaSF0y
         RDBeHpO7ZZXo4N4hz1qNrbmZVVGL2V1QLMFvn6tBwPEsIGAFA2RhMiUjYwOyPZ6fmik2
         mh6QvLh4QlzV95TJkX2LDuQ+Y9NQb9k/Gi1Zq2Hb6l/iDqujTjoyTwKtVjZjnsZZ3LMf
         9PB66Lx9OTCvUu3j3VqpnyZwHIq+4snz95LY63j2iNtWy9q7v5v8k5UHPTfLQcaCixyL
         rbBg==
X-Gm-Message-State: AB4q+uFYha/CCnsasredG0z8k5CENtk++CBWbB/lkafg4joz3YyYO9gH
	KBMKTVqYosPpmf5XXondjhJLcEwEHmroKgSFaAWiYHbRcVEQ14I+s9JO1/+0HVgVagE=
X-Gm-Gg: AZFdTZd3SXVp0yVikqdXB/oSixbKkl+HaLn/kqHSFnccaSQNpYBE1PctbGC28Ea1YqP
	g24jOjlqZ1hugZuwGQsMVcDxB7khwW7xjh9C8UHV539/C1lX5rfN3UVdsOrlIKHi4qT6FL510bU
	9vwU2OGS0TtOdD/gE+8hVGhFLi6+lQD7/+EYN34FIb1DzWCM7WYcbbOjjprXpkuw+yh6JKqvFO8
	iAR9czXJUzRRcR3dwFY06pKscRq8VZs8jMY/GpmlGOMMMXzewFO9o9J38GMVmg6GwWn20FPKYFM
	leaHuuI5+EZteUXTpe6UAw9K6juLspk57Qwzm+GZC8K0CCzZKRaV4It1nAd6dUmq/N/4eMp0AaA
	8S7r+fNkRVxyFkr2jUgUu/GiVQH5/fY1pSKYgB8VKrpIWgoNTmAYDS+90jx8zJxTJx4AzJYKcyL
	nyag1zSA37K+EeBXRAYV1yHe4fWUN8HinQcW5qmyA7rHUp0fXRExfyaztqJY8rEFySNogrQG8DQ
	4+aE9MJOIxKPJcNuy+PxrHQXd5rkOyFtiNLmEvsdDnxpnx9+U8WxQ85HVyaqDEfyM89wrVVvIsM
	Y1LuyGuwXMP7rnnAKy6sKV5QH+/bjUYjfYD9T/vPFQsi30ucvANX9kM5WX7IoKRjpUZCnNQxGgX
	QEukeARG32S3v7w==
X-Received: by 2002:a05:6000:2487:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4d1ebca0904mr26711524f8f.42.1796728129260;
        Tue, 08 Dec 2026 03:08:49 -0800 (PST)
Received: from ?IPV6:2001:a61:137e:e901:6a99:fef6:17d:44ba? ([2001:a61:137e:e901:6a99:fef6:17d:44ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31581332f8f.51.2026.12.08.03.08.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:08:49 -0800 (PST)
Message-ID: <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
Date: Tue, 8 Dec 2026 12:08:48 +0100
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
To: Mateusz Sikora <ms1qaz@gmail.com>, Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org,
 Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
References: <20261206001844.14858-1-ms1qaz@gmail.com>
 <20261206001844.14858-3-ms1qaz@gmail.com> <sashiko-outbox-252017@kernel.org>
 <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
 <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08.12.26 11:27, Mateusz Sikora wrote:

> Both would do the three passes. usb_kill_urbs() unblocks the urbs at
> the end, while usb_poison_urbs() leaves them blocked until
> usb_unpoison_urb(), as usb_poison_urb() does. v3 would add them in a
> first patch and use them in usb-serial on close, suspend and
> disconnect. Would you like cdc-acm converted in the same series, or as
> a follow-up?
Thank you,

please do the full conversion of both drivers at once. It will show the benefit
of centralization in the logs.

	Regards
		Oliver

