Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400367;
	b=yKPKgESnqm6HipIopG0eNSYYYGTjX8/msfK3NUQ05Y5PXvvnyAIagjVgaD9Y4wzWj2/3
	 qzto7R0//DdyMThMu1ybdtJeQL49Bo25AqGZr+M5+1jKQJRIr5Nits0vmEVIN3UKXOIVO
	 5OnB9aixsI+gddG/3aO8rhq14/ZzPt4i8nEn16MOxiQTE4wO3MMS4s/ake1qZVkQT89v7
	 gWHrw1xsr3MVmOptnDeOoB2UPQbk8itxhM6VtDZeBlJWykzikTYjeabqGsW3VYRnRmgVg
	 KPwg2Fs4gxEz59HXmX7+zrslt8N41WnjyS1R9rn3/xhiJfPy7PCJ6lYYBqJp6zJ4MqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=8QxHwxI8GMDI+BJyVE0BxnW9BkwnAwGZDkcsatcX8zc=;
	b=E05+SuWPrGcfN++PnBK5/scXtn0Jb/wT9VtroMgS7U+aqyddVyEF6RbMEVgXa+aKQvQ7
	 /2/36MlM6AUYGScTWCmtjGT6OQfb6Q21fQyEUg2SB4XXmtIZVO6j5aUv1FdOuk8dqYVLD
	 /IW8UY3wUJz91kTVIezy/Lx36cR0sZAYpG84tF/CClFjXosT5w84XuAFFJXJ65QQ9OHGC
	 uI1B6GFBlL5QWKzrwTrtksQIoobDgfuhmRsr6qsumHXVCFwJUWevTXBI7+KmbbVHThU/S
	 ngzZCCVulaYeyk52h+KDKT8bxfF1xpS6XS4KZ7SUvIJHMTfKyjvhNSpviPmJZMQrpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXLufJKr;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D101606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D101606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXLufJKr
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so3583805ad.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 08:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400366; x=1797005166; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8QxHwxI8GMDI+BJyVE0BxnW9BkwnAwGZDkcsatcX8zc=;
        b=QXLufJKr3qgGAJiKWGJF39IoKdtRFf9HhRo3Ie8RFYHt2HeXn552E5sth4n80EO3AZ
         Sre5KSYjQtRPiv7QjDDJdZGXRIVhNbU1rdmpp0J9jjF9EP3St2B3gqH0US/WRFL+gphY
         /0Ptp77fXSeK5k9ce+u1/1XZFaBvPBnLpXu3gNjLkpG60+snHEoyem046DPS/dmZb94D
         xVGREoKJRGKMvJ5C55a4HQSxhxnTvPpv/WkoVTGInj6DlgBZxgNcXrxrznkYNSATVXa0
         yj6jGhWc90JgI2nhxXizSyapjZmZsCQ4bDLgsdfnDbkiX7xp4iFK13vMtaIBx5NIs5rT
         M+Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400366; x=1797005166;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QxHwxI8GMDI+BJyVE0BxnW9BkwnAwGZDkcsatcX8zc=;
        b=oHaD32igk6P4KVQuOljJnFLHbQZUwX+EEuY0DTgfiSRsOVMKWeSW7jt8wJf9FEves0
         UaAfjofKbCKX+zRIwsAVL+a7+0E2OXQhT6Fnkr2UG+9PIxsI43pkOe+9D0lLm8Qqcg50
         CX5l4NnFHzjMLKyi+bfHzzUtxgXKb1nMBaGsX2nmTg4bisB6PRtioLnx8v8JFYWVGOH3
         BGvwZ68VcFgyrInEux0OOgP+M6r8UzNpdLwYdlR7g3jxGtAUl2zksCBLXVUDl6+q+Edp
         X8OKpg9bN9PzQODh3Eu9TtBjEZBpNM25kYhaD02OawCkMHzQ1gUW88kRmYI3rYr0mJ5w
         +XFQ==
X-Forwarded-Encrypted: i=1; AL+hErEHuSK4pO0zUalzsNIk8pJIeUwpKUJG9x5AOLPxYQBALbom9iSxj9arWNqbIJsSRj+veuDJ0RVpbhuNM/15xIs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGE9y4K/sOIvtVPzA92yqn5LuTV8+ch7rP/59wKozhHhiDviVzo
	1UhFpPDww3bZ+/0HqoMOveYDtWnKoGJr1jbATHH9O4LJVh5XZByBVt/4
X-Gm-Gg: AZFdTZc0eLEleO2214Cy4fug0GPe0toKtDjV4MU2GuPfqHkIyyDpt1hxit8PDPeYX19
	9O/D9BvhV82wut3RmOFHZcZJVlczFYVDwI006qRJFQAmPFQFbUqxgR2LR8x6OzuR5uNTLb1M72V
	2+aZVppcnWLBXcjCVHetcEio4lL3A+ko0rMwikVKruI8FKVQpo2DOtRuWvSIOn48eFkpoSTWbg+
	xDhEP4noibZx53kiK8GUSuZHviQoiEiH95hB0T/FY43tnorEuaxSi/9hqkUm2C3Apu6hvJQh3GV
	d8xxOXpO6qQGyzSHSgadb2smNAFDaGWYtQoPCnVzfs5lXjsV1PlkXFipU1+9+vSTuRPsqc9OC2D
	tszqdcTY5XBaofr7kEOhtDCI2ePd1CAaH73fJ7RtboBrJv/ccpXJYIZEj6lhAYxlll4mtGg3g2W
	i1+dhunUxtMVJTgfGQjAjNj3q3Z8XujJ1Sjsph+nRREycf7eaUz7+NxGuGYynGVG6pTLFzKh+Xf
	TGNvegRTQIRB19sKzke+ZBCMkJOfyvedd6SVeJj0/C+cBaCZSwkpXaUBppArnYSRBgps3qSBmd+
	JyH1PpN0hhWNLQGglrorJt7O9BGoFGuvy4j3EuBknhJRRiZFGho9zZRyb8QKE8NTpqJwsfQOGiU
	U54EcKM+hp28SX05bICGAXNZFiTzZDPG9cIGojnXkjAmlxqFLlAykSqn8oOU/2qE=
X-Received: by 2002:a17:902:f541:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f1b9ffd350mr23169485ad.8.1796400366413;
        Fri, 04 Dec 2026 08:06:06 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm14962405ad.60.2026.12.04.08.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:06:06 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 03:04:42 +1100
Message-Id: <179640028245.321593.15348754128136494597.b4-reply@b4>
To: =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Cc: bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 linux@roeck-us.net, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204155342.59512-1-asafbertizlioglu@gmail.com>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <20261204155342.59512-1-asafbertizlioglu@gmail.com>
X-Mailer: b4 0.16.0

Hi Asaf,

On Fri, 04 Dec 2026 18:53:42 +0300 Asaf Nuri Bertizlioğlu wrote:

> Could you share the QEMU command line you used?

I used TCG instead of KVM, and setcpuid= to force the dtherm flag.
Something like this:

  qemu-system-x86_64 -accel tcg -m 512 -nographic -cpu Haswell \
    -smp 1,sockets=2,cores=2,maxcpus=4 \
    -device Haswell-x86_64-cpu,socket-id=1,core-id=0,thread-id=0 \
    -device Haswell-x86_64-cpu,socket-id=1,core-id=1,thread-id=0 \
    -kernel bzImage -initrd initramfs.cpio \
    -append "console=ttyS0 setcpuid=dtherm,pts"

> I also could not get an uneven count from QEMU.

Yeah, KVM hides it. The kernel also counts the not-present CPUs when it
detects a hypervisor, see acpi_is_processor_usable(). It doesn't detect
TCG as one, so they're skipped like on bare metal.

> Have you seen that happen, with "Adding Core N failed" from the
> unpatched driver, on real hardware or in a VM?

Only in QEMU so far. But some dual-socket boards can disable cores on
each CPU separately in the BIOS, so it should be possible on real
hardware too.

> It would help to state the exact condition in the commit message.

Makes sense to me. I'll do that in v2.

Thanks,
Aveline Noir
