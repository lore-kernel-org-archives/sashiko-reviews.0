Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399777;
	b=CvqMlCQ2X+MFJbBS6fuBk7h3LqKKFFEwOJO+ZLqs4YxWwtDJuDHuOA3Ea0grogoeKSIh
	 mDxExFVf9fIt1BMuBBe/Ydxm9tx3my0CA61+9xiValtiCDYvSVvOfRnpEN+YKyhTa7Umq
	 Z0wi2ER3G1m43pLjR+pcvBG/NmN6TzWHcbSvpAXleG4bU+PvU/YMrf2nLpoL1KJ50FLoB
	 XaV/6rp0d2HwwhpHsBH86jFPAqgVh+LAPYPyW3IQ6ZcDnWnF3bJ/7tGn8mqCIYSRLzqWv
	 5vVO4F+/Mraq40NyEdwnukyyjx5Y6mxahEkgrUnHiByTDwpFLU0ziHv1+mheNFd020Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JYxJ1O/M/E/FnH+hFsA28eX6tL/p4XV6sNMk/KvVCzQ=;
	b=GJdjZ/5UKFWrhFbyQbO4ZXGiR9d6vMpPoxWjuu92lR7/HCjk/Qkbj4Z5AW0Sn7md+76H
	 Q3aqoVwQiV4EJn1Yg630bagxG8yhmPapqq/a7gb3+EbIqNsBAM0g0FjQpkkc69bxawwQf
	 RSPvL4DAsPq3Mq0VWQosyNfz3paq+Wiok6f1GKDXOzkgAqBtqVxyzw7SsJM0IbcMyIIZv
	 0OhOCGH/lU/OaaNzh2UtNCHM/mqzlBDIQU1oWop0heZMx+xXJsNNsaD8GFdYJMtDNBYeU
	 hgaX42ks4rpGS3G61684qDH49tgUc9SGOU0MzItXei6zEv9mf2Q9sKZ+vzxKBK5ODpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARyWIJZz;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7FF606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 15:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7FF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARyWIJZz
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb61185057so6328905e9.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 07:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399776; x=1797004576; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYxJ1O/M/E/FnH+hFsA28eX6tL/p4XV6sNMk/KvVCzQ=;
        b=ARyWIJZzPw06EgBWEMmQbJWHIRtliy62ZbOtWNlam77x7kEbubjmMVQh4Gwm/AtVoo
         quKk4VW6zb35mq1fpkgia+aYN0sMQC4Z4DbDCpb1BX5feuCkWyDX79N5t6mQXnlv9yaX
         FxVUPGdvPMim9Py5VCQ5tZaAR+b9vDTwhaD+P+AuMmq7gwxHCXlgl3tqjrvaGPtIwXDS
         ty/FZirwwkD64/w7tY3x22xAm4IHc6Hn8E1EdRJMQfEBdxdkFUU3KmRNu1sBXjzrU2Pt
         nappzfyOO29UPHFruz0MQjhSKDQU50QUcAHoz45n0AaQlqwfgY18fmPDI951IxOWE9yj
         uhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399776; x=1797004576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JYxJ1O/M/E/FnH+hFsA28eX6tL/p4XV6sNMk/KvVCzQ=;
        b=fIRfQ+irCAJxmup/DdQlkb9EKwkuEgXZYs3k0GRU3ys4YbWmTjdKEdit2p+SLEaYQ3
         IzqHVHoJjykY0S91HJX7k3jY/siYPh3n9/Q0deiFRgQUlP+t8rhyq9G6vR70aHFN7g3X
         frFAr1ZZ0nAPpV3DQV8+jYgHVfX8sPpxuj0B+LHj00eSgfzLC2axxP99WPZhb++1V5Z/
         bMBlBx6QV+DAZyLQkVsLBP1o8yW0Z59V0gIJfe1gjLqYQbwUXboEy0sxDkjxfFiC9rA3
         tL13g0wFFlRLW/XkM0QBbgsK/3MOoXCafnzXyWKUfCCdjGlqXYpDe/tLypniMHVcXJcT
         mNEA==
X-Forwarded-Encrypted: i=1; AL+hErG7kkP9EpwbLdjxtKwIQPgtDtwtkblW8HlFrR227Xm9Wi1vYJ2wARqZpJGjDU4KngdUXSt9Q8RduOBAxRMbFC4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9YD952NcE88ZgFewlQ9EcUC6vzb+bwGAhAezZBkybchxByNhDO
	9cHi+LedY5W6TcreYIGdYGJtAIYIea8pXD8UVa8C6yEQBUycmPa0IIvr
X-Gm-Gg: AZFdTZfrYVnQQCvhGPK4+NBb21bMfbyQgJsD30Nit5q3rSyuGRXGBUtmTjbKUBgEErm
	lZ8jwWg+VsuKB1BN6QTDcN/bnQYvo/0Cdfdqwz91wMSYJ0ZJYw5f1mmeMB21MWtne4j/ww2+jbx
	WGu3dMe/d6SUPpEFDis285ygJtKr1hxSx3svpahdNEmTaFOAtj8Y9/yiC5E2A+hGpDoTcEpnja5
	mqaD6uYj/F5HfSBOV6dzoCEYmoKZ+oZNc/mub9xqqwh1ZbMIjxb1+oF3xRiKyALT+n5y8FT3EMC
	zK6NIyJ6v2wmYcWF/d8vy0JmX3RsN82jxkVuiUBg3XxLN8ZrKC6iaHCJdo2yi2jLO1CEOk4DLvo
	6EJYTw+kwJt0iWcL668viQD6s62s2vabW8ctwExWP9SHNdDRC78i0DIKAYmMGHylQmzy5fkjEjI
	Jdc1YI6inDa/3/gCh3nt5U4zwjgRbUxE759DMJHiDjBr71f9r7PTubLGlcefcW3iyVfgvTQUgrm
	U8EIRqFGE8aH6cY+JqkDti35zxJXr2gaNgyGKavaqzJT2sF0stk8hMl6599HgKQ1Ccdf/4LGmIv
	3cVFWQ0GD4u3blcFO8kfjECMOVS7VFQ=
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr49513725e9.30.1796399775444;
        Fri, 04 Dec 2026 07:56:15 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm187362675e9.0.2026.12.04.07.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:56:15 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: jm5905938@gmail.com
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core counts
Date: Fri,  4 Dec 2026 18:53:42 +0300
Message-ID: <20261204155342.59512-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 05, 2026 at 01:46:08AM +1100, Aveline Noir wrote:
> topology_num_cores_per_package() only counts the cores of one package.
> If another package has more cores, e.g. because the BIOS disabled cores
> on only one CPU, the extra cores get no temperature sensors.
[...]
> Only tested in QEMU, with 2+4 cores.

Could you share the QEMU command line you used? Here coretemp does not
load in a guest at all. With QEMU 11.1.4, KVM and -cpu host on an
i7-14700F, the guest has no dtherm flag (KVM only exposes ARAT in CPUID
leaf 6) and insmod coretemp.ko fails with -ENODEV. QEMU does not offer
a dtherm CPU property either.

I also could not get an uneven count from QEMU. With
-smp cpus=6,sockets=2,cores=4,maxcpus=8 the guest prints
"Num. cores per package: 4", because topo_register_apic() also puts
the not-present APICs in the domain maps. The same happens with 2 cores
present in package 0 and 4 in package 1. CPU hot-add is covered as
well, since topology_hotplug_apic() rejects APIC IDs that were not
registered at boot. So the count can only be too small when the package
with the lowest APIC ID has fewer registered cores than another package.

Have you seen that happen, with "Adding Core N failed" from the
unpatched driver, on real hardware or in a VM? Sashiko raised the same
concern on b89e1255c92b, and at the time it was assumed not to be valid:
https://lore.kernel.org/linux-hwmon/8a756afa-20d1-49a3-8cb1-7f8c62d5700e@roeck-us.net/

The change itself looks safe to me: num_possible_cpus() is a valid upper
bound and costs no more than the old 512-entry array on most systems.
It would help to state the exact condition in the commit message.

Thanks,
Asaf
