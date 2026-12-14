Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272764;
	b=ZPgo+xNNeI0ylu2ZnEYEJOeI1DDQuM7CgZEeEGThJg+u3CP1z4sGtbUTn30PH1nWpLyN
	 XMFOT7oEYhtzQ6lcjlM9YX7VvLbOGIZyab5PO4rJZcriHLqlvDX45KFZJ0FWpCOnM9Gn0
	 HXa7ZDGxt/qthjsh4SLY8L4vbgTK5gsBjkbCG8UPKw+DmQwMsg6GHR2fLjgxEVLGdv3Ow
	 GjE2ZPaBNAtjZYFXEFZJmKNMuEaJYojsGBBJkyq8UwKYebb27ONrPgwy0z6fSID9Et/8b
	 X0KvbmZofVKE8tBG96pG+qyBuVmbMkxySUFFQnEhBFYVBkRKU2vbbQADvmptcNhAAPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
	b=CtQ03qLqN1bSQHU4Q8bAw5r7YXGcIo5Vq/aNS933Z5Go+BZV5bEMWo/D9jxgvCklLJXn
	 JemiRiXud2XCUwVt7ijeFypFijHjdCuv69beSAjXNG8rCKFUqCWXnNzIJPc79jAfrsLTt
	 1UuAmziRWvTPxIcyeJXNhI59xrfteUytllA77mqlYnvsqWBnZo2kfZESX466baRrhYRzg
	 W95s+OglDxckxqW7n5gmIc8RU9jQTc5OXlqC7qC1VPQKqWwh8gKQ4nsBtrY6Yk0gEDI6T
	 7O08xLhSKXwT2Vz4XPknngq/oKd1/b3EhR7ZKW6IajTV1AfTY+FDy/wmZ7rnH4xdtSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TooNyBNM;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E40D606A326
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E40D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TooNyBNM
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce1703db2fbso376506a12.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272763; x=1797877563; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
        b=TooNyBNMdT5xRuC6JxrKzE/Jh7VZHhVOpimDvQK35XrnfCW17bMIXAlBbmgPAOl3ez
         4YsRxesazj83APHyTRhPy5ECpBvpMvmViE0r+PJvwzTvZPjbrQi01MGZqpmL+SHWtq5h
         epYsvxmuFSrtQbLhrVvUsEyH1/Fr1FvchLxbKt12fJ88m2OhMymsYSQTYWSsRFHwLW2B
         XMT2uzcGGUv6pE9+4ZWTVmEx23Y/OHUXk2jFxlGHv6amPhZQ0Pwo7OGm4QSYyNOu7pt2
         Xll6c0vG/88/rSKXwhygh7E8RH68rmJ/L5uWhBrn9czjhNRWBCRyfLkERmOwRX6ieBMk
         Texg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272763; x=1797877563;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
        b=qHaFiCfb1Fm10ByZkPzoG6e2ErxgGAm+fibChhPKhaZDFfvytWt9JROeqicBFtZBtu
         jI0APYucRRDBqi9l81lX9jVFKPFuTBbLtczV6ET421lCqQY/HlnG+J++74rpkgXGSi0E
         KjVBMttGH+qh2IBzBt9Mul7eOGc20hmz5i0qmu/joukYxh1gOEpSc4FSiffVKajtN8wI
         HptyizPaQTjUOGdgGDMbj8vyx0MtYdzQzjsAAS6J6X34Rhc17eOl2q9pTE8hfNDkG14F
         BVn4p0svRmb8xc8y6MN03Fx5K0ZMP87lecPJ2JjShUmqitRkBZMkDn4n74Fy+JsBpqap
         8DyA==
X-Forwarded-Encrypted: i=1; AL+hErF4icDNeoQJ73CcXm+ijdsfBTThjbChONENtjF5uKnjTBvKIalmYEt5GOeGb7PRhWOt6P95LFMsKbQVu6vBn7g=@lists.linux.dev
X-Gm-Message-State: APuU4Z/CiT1zTpLxUuT/fpDOAp5S/J3BOKGmVrAECyvS9pMDXjg3uiMZ
	TkmmMc/Xe8tRcMO7Y+9JNpDRb8kPYXh6U7Y3BKxN5yOf4Ch8z43upIuK
X-Gm-Gg: AZFdTZc/v3+M0xZDqhZLsGn1He4KRkj5lpZ4YFhfAxImZHLhqncZQXimh8o4EHS7EHK
	K/ikJFkSFih1H7Zrp9jyBlKrh3h//9boTQLXsrZFvfrYN0hvXwgVgCwWSvWFDVOI986h/1Lv2ud
	c0XmlLIy3EUxXmUknXn9z7fAG7VJJIwiBcx2I4EvmskhyaY57ubLQtZSSMv1p3xA1qKbn9flaSb
	aklpcj4ekcaVYniO/l9QS+mehy4r2jgmiRCX+ckrQ9JzTvX8Czt3sdLnSdD71p48LlkRhAnSB0o
	SsLt7xtA1KpPwL6IDHTkUpy1TShabIayBXBGXhG8tWY1q1X3rIL3jK8CkUyoVi3SOlNb/Qn1Zdc
	RW5l/pjbIkufTPWFbzEn1WLExqY5D2k0epC8RlEwZuFp/I72vjPV36YuciFWYRJdIwmEqwtjYtq
	Bs5DyhkTQ1EuGK3V+SyolebMqLMx2Q+JKRrU7zXW2E4y/NAnz/ihC2eAJTTk0UdpxmONg53dDj4
	QVf2llwe79DNP7F7B3rBHN1rTbzc5Ez9GbFTswsj++ZLU4X1IViQUds7lL805SIm/U1CSy57rDg
	44uWeBWB+l/JPbDEmM3wYDmfU9W28L44yHol3Zt76vb0olbfbVw7tDheAv6gY1KPlIbOR+ZXn8r
	z3bRvE9ITmhKZLcKjbGYRGSVbktVBnkYwxXqToolIMHtygPl3C7wa3PkrbNSGPA==
X-Received: by 2002:a05:6a20:c899:b0:3fa:10b3:c8f1 with SMTP id adf61e73a8af0-422f4675f9cmr5988329637.41.1797272762537;
        Mon, 14 Dec 2026 10:26:02 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:02 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/5] mm/damon/core: fix 32-bit overflow in
 nr_accesses weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:07 +1100
Message-Id: <179727156758.77.6190007833080057870.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-4-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-4-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:41 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
