Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370145;
	b=PX2gVusHxUf2r91sSa/ggz9qhmLcoubycg9SHhC9w32USnZMxSJb7DAnCdEr06WiPFrv
	 uFNFjZ327TdDqK1jfL0rjLy4ih1QCHKMzcvOFnj+b2VAcjkyurEHup/3UxXgssDQ9LWf+
	 CnqX/Zam9O0zp777dReTH2peAAsH0sQaDDjC1N63DaODVCNFSsfCufAhJowVq93iQhIPb
	 3wzc7tqS2i1afUeNzAIY9qROUx2mbR/tR5boEfZU2iX2pro1M44NCAKvRGPhTdwG6oH6/
	 /JS9TqQiY4DlyBDDEsHQfwlp/XdL8uGD6kZzMQkIaUhYWY0JOdBymEBQ5HNQLNBX4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 Cc:To:X-Mailer:References:In-Reply-To;
	bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
	b=roefG1yoeWAFKUo+dMZCfpx3oF7E97y8PELimcNv1pSCyAlrzZ082c+Kr8sDzSeZ08pF
	 Ia2Xoc/W/ytrgVB4ichVXIo55DcEQuPWs+J4v3xT7NoSGkL3TA1DiYV61iTXNCfMQaWWS
	 0k2MCEXneG1X0j8eyw9yH1+Jj9taGFUQE4H3kQbVkbA42jvHtS8R7+aminaOgAftjIAol
	 DUA+MpaPXnBQ2oZXtOHy3FOQ8X42vtTd1JJvQuKRQfnW9EchVZ/hc0fxmkIX7FobAS6pu
	 tInwDR8KkNU+oyI1wFqAShC40TeE25GK4ZBniywSVljkxWM6e75DdtLx3/twEQP4b+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUpHv0+X;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF606606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF606606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUpHv0+X
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso515638a12.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 13:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370144; x=1797974944; darn=lists.linux.dev;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
        b=jUpHv0+XmMnYG3WtW7ZyM7wkF5r52EsyXQ4J9IUnFaNjAmO0dFcV7NM1Cpybw9N0vn
         WrSh0VrKDh/pMOI3sK62xSL3237HXcCL5KFdcbaoWA5D3gTfC4R9rCcH586AM6hqT7X/
         5pEeuf/OQJoc4U7ZPp5Zdo+yN/YU8j1ZlrBwjthpBrBQxRco1kSlB68dGYq+8mrEu2v0
         m9rdS2vYZ0I5YQ+LZTnZ4PaphTr+RUv9KH0mFTtZ7A8xv6xSxKWjWdkJO7umeBqK7JFq
         wnbmW+CUEULCpCSqWJlYLgTV8wpCQTNTIT+0siHpIOdTHBfvpxDHHZd5dZotc0fllKD4
         A1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370144; x=1797974944;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
        b=ANrE7CGM/B18UOffVSixQXUWnHw5YqTyXCzseECTUFYjStmw/n79zdLvZOIjQalxjh
         5XznGksxZIyBEcSmwNh+N5OAV7LcIM1Y1BLda1mETpHSHGvlOLZ/ED33XiZ003i8tyx1
         vXfwRaKFg/scs2lLj9G19XnO+6UuvA6waAtMcfdBtUjj5Voaiav8Z6LsPgWYpV4PE7Xh
         eAQAqLbVC1hEGJh7OIclL6PfiRoXuAXdQ7uDZMMj8vyjrSAwYz9HrD7GmS+AGie+rpNL
         rTTy0y2hhmKlIJvtEVbJKNQi1W35w6XtTv9553VQHt0NGWhSYTWKDGM/k+lsEs9BbpmQ
         OgeA==
X-Gm-Message-State: AB4q+uEz16PTZUDQajpvCdYjJN0fefujyEw2zlnXlmEGUkSBeOb9AwWk
	trTngWvFDivQiSXmsh2K5sRedSp8flV8ETWK/ncvwy7TmhRk38b2+svk+LAXgWoIYCyLgpzQwlC
	mA7WVSw==
X-Gm-Gg: AZFdTZemtKkBT6v8EAvV4nemwUXgKBRDsP2WsIctv0rwCaT51QRMAQ3tAEE4FFdCUOs
	oE+GQmArE2Bt0EaADMWkZFUNbWggCJRerva0i0JQhhKe59/7kmhrzNnWf6bfhsk5wUMkgfj6oSO
	MCsenINid52SblSF4n3T2vlR/BPnvAZwmbRJlY7Sg3uZCu8mKhRhzaRkhx98HR2NrttNLTn2M88
	vwEmlNpqbCOR6IBOyaBgOzcIFY2yNzpR5CjQAdpkwE4xg+eUfUFntgc6RB7vdtkkRm1f2CT+veV
	Trm0dD+KYIT39Rj5TpFXKj6BQCXZYNGVF6HZKVYTZ6DOZoka1y57I8e4Wz+jqasGM3xBtSQl0Zt
	gdhBejJrB3oZwaPvJPvS1kvkBuKMP9Wx6bgakA01F6l4jQJu22P9UlFu7xB7esOOQ7oWZo//UIy
	meByuJIHbfZhK3gAifPmB0OPWtGWnOcDG8v+kZhMdXRuY2CKcBgMSQedumABT5JyIwIWak/CYFw
	5YtXP0v+vr6/iljbOHWn+fp8fHM20uLgtsuVTnfPZL0izSO7X4Y3ckoLxWSYoodgJ/HGvn5qqXK
	xorinlrsjILhIMrWRqL20xSSTZNmWG+6IyBmpFQwwccegChD7PyR88x0qhKk2NEM78eU0R16t7T
	bvaKyV5PMWg==
X-Received: by 2002:a05:6a21:3282:b0:3eb:818f:619a with SMTP id adf61e73a8af0-4285fb960e8mr117516637.33.1797370143557;
        Tue, 15 Dec 2026 13:29:03 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6aa5csm333563a12.13.2026.12.15.13.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:29:02 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:29:01 -0800
Message-Id: <DNLMJG3N00Z0.1M65T61SSGZK@google.com>
Subject: Re: [PATCH v2 00/18] selftests/liveupdate: Add PCI Live Update
 selftests
From: "David Matlack" <dmatlack@google.com>
Cc: "Pasha Tatashin" <tatashin@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "David Matlack"
 <dmatlack@google.com>, <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261214182938.3188494-1-dmatlack@google.com>
 <sashiko-outbox-269421@kernel.org>
In-Reply-To: <sashiko-outbox-269421@kernel.org>

On Mon Dec 14, 2026 at 12:19 PM PST, sashiko-bot wrote:
> Sashiko has finished reviewing this 18-patch series:
>
> - Patches 2, 5, 8, 9, 13-16, and 18: no issues found.
> - Patch 1 ("liveupdate: Export symbols needed by modules"): 2 potential
>   issues (2 Medium)
> - Patch 3 ("selftests/liveupdate: Build objects in $(OUTPUT)"): 1
>   potential issue (1 Low)
> - Patch 4 ("selftests/liveupdate: Support building the kexec tes..."): 2
>   potential issues (2 Low)
> - Patch 6 ("selftests/liveupdate: Support test definitions in vm..."): 4
>   potential issues (4 Low)
> - Patch 7 ("selftests/liveupdate: Support kernel modules in vmte..."): 2
>   potential issues (2 Low)
> - Patch 10 ("selftests/liveupdate: Add a test driver for PCI Live..."):
>   7 potential issues (6 Medium, 1 Low)
> - Patch 11 ("selftests/liveupdate: pci: Add a test with an endpoi..."):
>   1 potential issue (1 Low)
> - Patch 12 ("selftests/liveupdate: pci: Check PCI config writes w..."):
>   1 potential issue (1 Low)
> - Patch 17 ("selftests/liveupdate: pci: Test ARI Forwarding with..."): 1
>   potential issue (1 Low)
>
> Detailed reviews have been sent as separate replies to patches 1, 3, 4,
> 6, 7, 10-12, and 17.

Here is a summary of how v3 addresses these findings. I'll hold off on
sending for now to avoid spamming the lists.

Patch 1:
 - No changes. See my reply to patch 1.

Patch 3:
 - Added the suggested Fixes tag.

Patch 4:
 - Build init with its own rule, which creates its output directory,
   and include init.d in the dependency files.
 - No change for switching NOLIBC in the same OUTPUT without make
   clean. Like switching CC or ARCH, that needs a clean build, and
   vmtest.sh builds in its own OUTPUT, which it removes first.

Patch 6:
 - Fail rather than truncate test arguments that don't fit in init's
   buffer.
 - Avoid expanding empty arrays, which fails with set -u before bash
   4.4.
 - No change for TEST_ARGS being split on spaces. Test definitions
   only pass simple options.
 - No change for test_check() running on the left of ||. The only
   test_check() is a single command.

Patch 7:
 - Avoid expanding an empty TEST_MODULES array.

Patch 10:
 - Register the misc device last, after the PCI driver.
 - Check that the device is bound to the driver under the device lock
   when getting a device file, retrieving, and preserving.
 - Don't allow unbinding devices through sysfs (suppress_bind_attrs).
   The tests bind devices with driver_override and drivers_probe,
   which still works.
 - No change to KDIR. It defaults to the running kernel like the other
   selftests modules, and vmtest.sh passes the test kernel's build
   directory.
 - No change to ->can_finish(). The test binds the device before
   retrieving it, and LUO caching a failed retrieve is how LUO works
   for any file handler.
 - The session leak in luo_session_release() when finishing fails is
   in the LUO core, not this series. I've Cc'd the LUO maintainers.

Patch 11:
 - Treat a PCIe capability older than version 2, or a truncated one,
   as having no Device Control 2 register.

Patch 12:
 - Write the marker in little-endian byte order.

Patch 17:
 - Fail if -x is given more than once, names an unknown register, or
   there is no bridge above the control endpoint to check.
