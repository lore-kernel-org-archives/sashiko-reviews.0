Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972323;
	b=HOgsFMgmAClx83goAsyDqOVZI6qtEJiP6Uf8jOSJGnEntZMBXUQ2C31VJu9lno6tmq+t
	 AoV9Spgu8tUwSeryY9R97RplBVu/t0vHS5AVEhdMgm5WbEqhhX3s0rjRLIfzszK0mWM6o
	 VfpF2twKQSHxg9JS5ZFP5F9YJpnNh3u60Xs/VuUCYeViWsmq3j8y3ek2Po956PlJB4yfO
	 1lOi0zy6I2TMj4Cu67DdcM9gPAn59XK2Hha9RbqC6I6yoEgcne/VZoB44u2usjJmhp0k8
	 53Y8AnQU267rjOAJNEUG/eVXHViKg+u6azte2NTG53QWS5g3VD7vEj4mlL4VNqNKYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=URY4Fd5uAwoWq/+fam/E4qYNXkxqAtOktQZU0a9oZF8=;
	b=NiSczjbPXK4szfdXR1dB2FchHLiKjXX7xOheU1gZ0ymYQVvqD9Ue3zXMj0Chrtp+fQ4f
	 wD8fZcwFBV3cYmtRndpx2pM2Vh4LjlYSjmo6bYSM7wWLtbqhcvPTycz0xUphzdIynE+t3
	 73e9yzXFWASXUIMq/wLUCr3sY69bn7aoFyI+P27ANWZjCFPNWi95tlvAY4GmDulqslOJt
	 V1Z1eHh4InPuHUw2L/ZRrIFypdy9w6NNPlabDwuolDkcrZYhfITokNYmNQei3QfOkBQWT
	 2dinURpTgiNOgDDXmofDvmkJTl2N37dVjtpA4EcycJ7gWo9a4uWAUhNT6POcGOX/0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnz16bMk;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCA3606A681
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCA3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnz16bMk
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so1778315e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972321; x=1798577121; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=URY4Fd5uAwoWq/+fam/E4qYNXkxqAtOktQZU0a9oZF8=;
        b=fnz16bMktnsdfOfXgRVm6VHs4r0lIpdOQbauif/cq+mgvZHQRhrdRINNYyGani3pC6
         kXllZX45xp0nGRjMjp2Bc/OklMd5oeMo/PYWBZWRndJQVk1jOiHY3wo55NajPduimd8r
         bcwj74qrV/v4oq7mt9Yb3PBK9HLvnvt7hzuuON17RYmGrKmmwx22J69Xwb2urwpokl/D
         SfMS2zCfW5TodbJ/7N9AyKGtWvjz8KSN9JkFoJcISByQVCJkVtZl3VqdO4J+H4D6DAJV
         eCxXCRtpbZwer/EOBlFbAZwZuzCtBFeBgl2NyaYtuNaqRwyBEsJ4bjsDtBCgByS5dboJ
         M8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972321; x=1798577121;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=URY4Fd5uAwoWq/+fam/E4qYNXkxqAtOktQZU0a9oZF8=;
        b=CI697Tz98a3CcV5b+UNkIQNQYNNH3XY4M1p9/ejQ88vJ2hPqi2K2qTRtp8EPCsgD7s
         CpdTkKtCpyOIa4cq1Wlz1qy+Tes0p0p5rYGG/A8gfXD1Vkmy9qq9cgn3tvU6v5J21vis
         082lbUckLfIbxEf0JS5r8iL4WjqQuImNQ3BXSlQqfgpl9dVcJYsanLR5pwxlLCo7SQ9E
         QXe6vmMXl5Uk6vQjmJnHswbEY+RZJXlRW4flRVG66QurcGTWcpY/PF8OdvA54/UuvLPw
         FMADdeFoVXNSbzJDMeMm+jSl6AqNNeyPD5lVw4/D1N0AxKqGxBMafuxN9UE8QVz5O4we
         sn3A==
X-Gm-Message-State: AB4q+uHWFGYZe+hdnu6bvSBQ769HVok94n/XbmLaZNLD9Gf10exavnk+
	51DqVi0FHXWqM0VmH39/2NlePK4IrDG7gVQNdGJCG5A2/8RU33nNQ0OrDDf5cg==
X-Gm-Gg: AZFdTZdv0i2BT+3GpMAJZeg+SUbnL4e2CJgKvt6a7f+y3L8JsMEvoy+paOpwUtI7i1c
	wjjwFpklD96zYNjwUk8w8qEWgAQihiQCzvXpIawgKJgMoE4tal0XSHw95AmLRVltYewYg0sGQH2
	WGzmFsV0yzNRQQ77SMfUDLnPgc/qpyyOO/OoxUWpeZZH1dD3yKoBdFT/Z++f/NLFcF0NGy140b9
	oKu0g3/n7oyfbd7ydiOinD5JBHXXnttUr57UhVEDi1eGXg4Cf5QzZiTlYYxEljHVUAGPzV8M6m+
	FEbuwuhjefMV6uPSzRcRHf9q6AMuL9mhEdVdZw52G8/l5TNowlBiSaXG3Qs1ulegr68qiATLrg3
	cwFLJsFq/gjmj7vlS9y6vnx67h6Hda5KlxF4pvHmU8gJV88h9saa/qke3JoDQyKvyWRIpqZPsdQ
	NZvp20kp7AhFy8jiBMfS55B3JOlZGihEbe4ew0cjTDQ3wWU/6XIsWz0Fz4rOnYZnRzQGvFDP0vh
	xIxOTr/yQAyOP1nNGxQm8bNV5brRA9IfkhvrJ0NQvVTLDe8cQzAFUUXQ4rExvF6Mq1rB2DULCDr
	2CnB5qCWEMtNjpMI7cqxnjmlJie7m2Qz0Nl1UeU+hquDofSRUKositXN6QO7o+9CPF3zCcztToA
	CgKF/M3UxB+i4goaMHKZAU7UosxALBFvaHg8CUWLQTEwqAmq9uCUSLib5
X-Received: by 2002:a05:6000:22c1:b0:4e9:bad8:ace2 with SMTP id ffacd0b85a97d-4effe6c2643mr6224135f8f.4.1797972320766;
        Tue, 22 Dec 2026 12:45:20 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm21325068f8f.58.2026.12.22.12.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:45:20 -0800 (PST)
Message-ID: <b15eed8f-b386-44d0-814d-7b0083da7b18@gmail.com>
Date: Tue, 22 Dec 2026 22:45:19 +0200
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
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
 <sashiko-outbox-284644@kernel.org>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <sashiko-outbox-284644@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Can a non-privileged TEE client use this to pin unbounded, unaccounted RAM
> and trigger system-wide compaction storms?

The existing path is not accounted either and can be called repeatedly,
but the per-call size and the cost of alloc_contig_pages() are new with
this patch, so the point stands. This is the first question of the RFC:
whether alloc_contig_pages() is acceptable here at all, or whether the
buffer should come from a reserved region. I will wait for the
maintainers on that. If the approach stays, I will add a size limit.

The comment is wrong to call it the contiguous memory allocator, fixed
locally.

> Will memset(shm->kaddr, 0, shm->size) trigger a KASAN or arm64 MTE tag check
> fault when crossing past the first buddy block?

I did not test with KASAN tags, but cma_alloc() resets the tags for the
same reason, so I will do the same with page_kasan_tag_reset() in the
next version.

> Does checking get_order(size) before validating size change the UAPI error
> code for size == 0 and wrapping sizes from -EINVAL to -ENOMEM?

Yes. On the phone a TEE_IOC_SHM_ALLOC of size 0 returns -ENOMEM with
this patch. With the check changed to

	if (PFN_UP(size) && get_order(size) > MAX_PAGE_ORDER)

it returns -EINVAL again, and 1 to 64 MiB still allocate. Will be in
the next version.
