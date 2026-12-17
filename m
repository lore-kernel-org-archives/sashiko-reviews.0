Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519881;
	b=SkQkp6RR2gyntfjyp9RsD/1ODxVmI5RzaFNFLi3Zm13k5FEB1ZlFO+Gay+Ur48lPYh7c
	 3EDzYmmX8dM+GdJyl9BtyAeLh0qXEx/qw0pDTESqqsgDnO2wRtMGxQfg6lG/FaoDb+Qyr
	 2WqD55ApBA1XqHHSo3w9d9HxsnjSMRrpoZo/VbpnhnRiMOrnLr17X15mNVSZE4ImTWkOV
	 mFWJRm9MQWqVvvn0yiKcM+rScAJryr0LjCo8UhWu2Zfb5EgOUpmOFqfBfmHnUNZVERfoA
	 LfwS6kxqwx5KlJT6Oblcacq1y2X7nEhuAMR6Kh9T6VQjVheM2BkvmgCh2x22b8rf1qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
	b=c7ebilZrzOM4ar/CoRsk59vqX0CBVnSJiCAbHmZuSMitFY6q92X6SJWaQLWv4EBt9Seg
	 YgGrOk+IIC40tSekIoZPkDcAZKg1kV9DPazMBBEvrP2mk+lyLBwoucXc3WhwpqfJIeMmQ
	 IJsd+50CwcS/RED1dfnVDpNjhxKAnNkXk+UIrvl1S2O/2BzmmNitQraCU47Fp2abjw2cs
	 +5k+h9aqID/FONvR1DnO658KKt7sjJACiCTVIFG8o4bDRZXrmO0IKS76Wr+Kgyl1yNo/M
	 fFtEw/0nBkcpNUE70oPfWQJPL5kDllvuE3uG+/eBzSTLaliXuA8hMidT6MRXumZmCow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DaTx9UPx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A0A606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A0A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DaTx9UPx
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4a7d3b51156so16465fac.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:04:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519880; cv=none;
        d=google.com; s=arc-20260327;
        b=P8KlVeO5ekjQM2XPMmFHflY9DdGqXY+ObwNuNux9h+cYXcZPD01qH3JSAfi16OH0X5
         xRKAyCK5Ls7+DcfiuLgj8wHsq3Uh3b/aMiqRl65k5JLiPDqoNUU6ukmZjOTnD2ju/3lz
         d3NFAf+/EcyMbpngNRd0cjSIPVatKdBk95UzheCz6xQNWUgB9Qd6Y8mc5LANjEeC5XSO
         hNxebnYxhW84uMW5IjVqGK+ABL3sKnQs4JzAsGJNRcmiVvQPW5++qnjjHM4KY5A3fEt5
         02YEV2dtbuzEEc4pKqjOabet7WCz0qgXploG8eGGJufXlrdTr0W9DQCoiaCAX/hBBzdK
         mBYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        fh=NffGspn/MXCeYHykTCXuOjb95stCr8+eFc0xHXfWB+Q=;
        b=HtKYOoHGbqqKRmAziSTDFdWMJugq5Ai0pgvfOs20SJYK3lt0p4/HKJw9pYH4aPjdBn
         ZzylS4PLhUHRiaGXACt9UF8xEV8jQaEIgYE1ErZuNGRTu1+S8PvQQfr5G+uVRC5u0chv
         DkftFhRryx5QnqGwjlbXqmNMrhmScsMTAdo7ShYUfiNuQQxsGKm/vqlF4je0XXzJuxK7
         o1qZgmyFyLVE4F35+ki6Mec7fjdV0f7a90BPNZK6z4gr2yeOf0bXLfyWIunIWehlnRXh
         NeRD7NF+9O90zksoFCCsvuSlDnI7rCV29DSlNfxIsU1CV/kbeMNEd+sxZCGh8ZF2qyu1
         wM/A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797519880; x=1798124680; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=DaTx9UPx0XizK0Ydt4/uYMhqdtxGDEutdwhZ8V3TC/sIY6YfiLg8Wqv2I3Dog6BkLr
         h1hvWqBeFh204vWaKWsqQjqPgzzjo2vKPw0ztcgwlZHQlqPY8kaC6c1NyFTs1QdUqdjI
         w30h1JiRWHLt2ll6yFAQ6GOaURFRx/ZYChDv5CXBwIshDe7Eh2HaarMVzWL+XfN/T4ez
         JcU613OckZ1HigczsBHryfHv0NFO/Mz789xEV5eND6TX5pw0DLKolxg+GSbkpdc0EJ6d
         frrtu6V5baC5WJGNjDBxq7UCBG+Jz/6N0j2BrycRek0V7f/56RvNc5LawZ9SGWaHS31D
         X/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519880; x=1798124680;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=y6JU/KidfTokhGVnRa2p0A2wjGH84T5mH0dx7jQGZwWq5AALld/JbVeieC/E7dd+6f
         unyixuL3XTVxhWZqsM37hFpZfWQ/a/yU0Iqz+lDjN/YKyLQTjEev/3dhOuYJxhVgNrEY
         PaxbDhLZIqt3MGo7AVJ9o0KbprNB013/XPoFdCTFzR8RxNidX32jyBp5vrJqOlcKiZA7
         62Ek1TsIUHS+bmKCNwMq7G6YKB1sJpE56Y0waj94Q37a4mFF2k+dd02EFTktBTfS90s4
         Sr4Bt+fChZqcuAjvNhHuPZirr58oiz4jjfNM3YdTK1XiPY4wAgmcrmdokFyF7fhJuQI6
         Hlrg==
X-Gm-Message-State: AB4q+uG0jZTIUmCZiFykmdkuRIy86zXaM7r6rYtLvYpU+oytm1XMhU9l
	mX4hLU1IuniewG/t+9SdLh4fj77yEFl/xjtzOwH6OZsKJOxBWqyZlxFwhZwpC1eLn4OG37Uvk8P
	TQe1jN+P2VxG11ZGI+WgYZkOesw6P9wfDKZ5TqeeiqxuU1SGUHPeTruHoZg4VKPjp
X-Gm-Gg: AZFdTZfDjcoDizQ/TqJijl4hby+NYRP4eyq0qTcnndhXgFlvhDuAG2KIbwk6vmVVlL+
	FH4fpPsX5EiEQanuv92ir7aG3qS8GLExwq2zp66PWHX9gGQIvjM5QJ1y82rutTsrHGfgviP4+yy
	tcpcL9MNpxorBlDpVCnUsJ9P0kWVRDdJKWc0K3AND9jpdgOtRekslYob9ai4OvQhNPWnDijnya0
	UJEr6cG7oGoGX8FjIj1qphei1OicvrqkZdn5bmt7bChOSidpdInq12nfoxfRax5QrOnR6x+m1B8
	Wnq+ApuETDIvwLDtNvBj/K1peQo7bZxD2+MoL8GqV+mB6b0PffYta1iRmI1Y655El++wEenbxqF
	W4ELSJ4TmiRsF/lUmH4hDCnHWYyOb6oOlwhD5/msbxESLOtO1tpzO2Q/oL4c+NXqdS/AhbTOLpO
	KBTX4=
X-Received: by 2002:a05:6870:b295:b0:46f:5b3c:90f1 with SMTP id
 586e51a60fabf-50c8d857b27mr2222250fac.3.1797519880145; Thu, 17 Dec 2026
 07:04:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev> <sashiko-outbox-275443@kernel.org>
In-Reply-To: <sashiko-outbox-275443@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Thu, 17 Dec 2026 10:04:29 -0500
X-Gm-Features: Aa3M54pi5J5X5IGYmE0pEGir7DCiCYl5L_DvDeaTp5yvFi03BCaBjTjNfQDURNg
Message-ID: <CALgo1C9C-xbC_WpyS-MJpiftJ3R5CYXa5HBrKd6j-mMO-S3fDA@mail.gmail.com>
Subject: Re: [PATCH v2] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 2:07 PM <sashiko-bot@kernel.org> wrote:
> - [Medium] fstests: foreground sync_range -w can deadlock on suspended
>   dm-delay
> - [Low] generic/816: missing sync mount option exclusion causes spurious
>   failure
> - [Low] fstests: stale PID kill in _cleanup() and polling timeout in
>   generic/816
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816
> - [Low] fstests: generic D-state poll and unchecked wait allow false
>   pass

Ack. I'll run sync_range in the background with a timeout, exclude
the sync mount option, kill before resuming in _cleanup(), and check
that the truncate was blocked for two polls and died from SIGKILL. v3
early next week.

Thanks,
Christopher
