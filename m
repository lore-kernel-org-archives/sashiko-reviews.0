Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907915;
	b=mPqgVWPROOYDChhPP4pY4aXn+wHGarIrTpeDccWoAzLjW5m6Tkl3KIPLV8YHTNp8wsOk
	 /2j8t7CzDINQLvByLUSAkiRfURiSedB0ZVugGmRg/0eCyGjT7DhT2ZQaL9KRhHIU2Ox3F
	 2D/quo5oytOI2hX54PG46XnwtT/Ur2E33vQDbHw2WOp/X8zQEPPSNof6D5rBkWhwbwvMM
	 uqLxKX83iUi667KFuGgc8CB49GKahlyezHObtKiKtXYlND5T8cVLgUjtXe57PoyGF4nfv
	 Oufqkom+EVelee7sJ6zky1wNIiNyaeskcMazegmTEmZLHDuOfSvxW+ZU/ph10CikNZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
	b=JijfJlkrsQWnsOiwfcwvlbAyMfDhuFUnYWPR052u3B7SfDj3rX8ZqGGArAz0eo2JSDhE
	 j8T9cidImzCJ0HkmWADnGo+NfeF+qf2FFOSimgX94+TDf5INauhKDkju+MBJ+Bd/NaZy1
	 U4QS5zDImYuczBJFGoW8xiTsfpV0Hv7JkvEEpagFy+QQOW/B8IEkJSp9mN+BGElLKFYF+
	 uXW1xo/j6Pz+2AEXjpjP9fjDBOr+OxTxo0pcZDxGs4D9ZeX031FD3CeT7QcZ2fAxwcIef
	 nvCpqO9c5Zw/o3ya8I1vPj8PpSlPAxae9MQ1V+JPggio2fvmW2Cs/NiBCeQsValpPdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UfnmbH6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D27606A683
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 02:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D27606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UfnmbH6G
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86445073d84so53784a34.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:51:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907914; cv=none;
        d=google.com; s=arc-20260327;
        b=FkofTi+ACPmrBoogixgxFVEpQf4O0NqHnKoZn2tY/o+OYxeXQUaQlg+As3Xpb/0m9I
         r96Fq4CmlNCX/rlpp5v4cdBU3eT5yi65DxHdWiBbpjRqCgsllsn1a2SyuPAFkJHFz5aD
         z91ShBRIgNDnWJRHcvsg03YV577bdB5kaGhcSmgg/2nRzsfsUf/1bXkWHcGrZ+yA8hQ8
         SOE7UDaJl1lViokHga97WLtY7Y2ueEEWXlINzseFK+lGQ9HQhlDlRwpmL+KP+gGGazoo
         cBH/FYLuXe3me3KtQRuHdABrvDiVAJuEAq33orxa2QJYg9VIWGEQANMD83+eY43NJGsN
         nN2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        fh=NffGspn/MXCeYHykTCXuOjb95stCr8+eFc0xHXfWB+Q=;
        b=fZ4giTQsBbK6bUa5D5BN+PueGfughtJ0NC2gP9DH/Rb5XR43qT8UaatxS148++bJDV
         zxwh0p2i3K6ZpX0B0wRAaX4jvOmzsUD5LdX9QRPVIU7o3AlBOyhb4SiorydJOX4TCgMz
         p7oy5cxfZZubb72YPn5VHFwhXkuOkt/O+2O9KdwbPKlCUpp+bbsP8YKBNQcYyZJb0PXV
         vtk52Xl+W1Nh03lLxfqkoR3PHyNSMzawWgUalYWFqnS7ZLGrXCxo1nDNutaBVy4heBE9
         p/Rl7ShNHyfBbORM2oZtQaTqs+4TvbpUYdMffySoE5/5SIKw3iq5G5d1KWjcrAd+C8RI
         VMGQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797907914; x=1798512714; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=UfnmbH6GahBeRXZJL+fDJn4MLhMD0mhDLoax+6jsyegxxmd0HuvhhU6DEiL5hhz+2D
         kXOC5fUV3hT2/x4u+DS6N9R8GE/tY+qkDZ6veurEV6hBZSDnJwhE1iVbNOwBGile8WPZ
         GQuCnCUDw75IZ21zgvrohIET96jjXaE0jTMjL7hXFLLSnIn5jRCEteQwWkQdoRl8ky+z
         E35JXnwuDXAHrfv6By/8sUtZf3awg3xt68YZASxBrh05WZyFBv0Dg19uHRkqHhsbeRl0
         jYVKgTnrUNdz7jsxEzqq7DfeLCctilL7YnNeLRrEfWj7+s1zXiuj1qqEJR19PKV1bzRq
         LIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907914; x=1798512714;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=IDZTCNmANW2kaO41LPqd3mWtgS74fz3Ag6T0ladTRvdEBe/VHVOidGPe9FMfefoNDl
         /ICJVzksK68qJOBo2Qvcz0frB7ONU+nbIzjtBk1WlS38v+k7a/wOtfsAkdEKQKxuOuPj
         FqeYktkTQl0eKXS4zOWv2UokW0Yat+Dx4Z3WKkOhq/L3TbVnZhJfWx9baKOgMpPhGgWu
         rVb7LOnUtwlain+qp3PT0LBaQD5E7NCm9E3OblDpk2n4pmR04ZXuSGJebAmdQ44be3qC
         JzcjYirVKTGJywyjsWfERSoe4H2W8dNTWS/FR/pBgWWHjbNzoUpiwEedvk8+HTZqgtxx
         oy1Q==
X-Gm-Message-State: AB4q+uF/pz7KK/TT0QUaTSTqRICmCfYQYKVmWhVbbUOsgcypFLMF/c2X
	ePRSToZJ93WjRpBSRfWFJGEqSfvUP/w4Md3DrWlZaZ7zd/P7sw38NRdZpGoJGHzd1nZG8TKtVGQ
	aViixYqY9lWbLNSNwnobZrBb6oNvJQdH1ZEei/2/GcIUEjok129hz+n76KZg=
X-Gm-Gg: AZFdTZfb9r+8FRTXcNs5DTKBSsZexYbxqNBeOjIY6f5rL6h88gpQLTnguupfU7OTqoa
	NMNo+IavUh1dEnV3Z4ud2fjZib7CSpsXus9rYa/+mC/rMy8xkWqhiM0FIJ9KuXhC1r6NbRER7wR
	rQsNMvaGqtVfb4+zheARjVqn2ThuxjIr7ZGdvT32MBw5Kcb4XBfolY2yn9TWTYo6w86lnFw00+k
	xHW17ph5/nKWRHtVVdrsKAl4krd1f/IeLpBIkmgnT2PLjo09u27Z2PNs5hghwmIsF2w+TcHSzjx
	Kjqdexc1wuqaGyd0o9QJ/fRcSRkhWHb+4LobkCTckQLpX+02heOPLdFVz0ES/9o52yI6eo3FFj2
	Ikb3O0ktCgMBGFMJQxnz401R9bwUF5vFc4bYUr6YLYagiBq97EGZlnotG
X-Received: by 2002:a05:6808:1a02:b0:587:6567:e7 with SMTP id
 5614622812f47-5899cdb87f7mr1153985b6e.4.1797907913811; Mon, 21 Dec 2026
 18:51:53 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev> <sashiko-outbox-283617@kernel.org>
In-Reply-To: <sashiko-outbox-283617@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Mon, 21 Dec 2026 21:51:42 -0500
X-Gm-Features: Aa3M54oPxYFfKcBKkSjXfnNmQrS5qsIOCf-QLiwLRkf4KuHd6ANFJEOnu7iYMWE
Message-ID: <CALgo1C-ggJJhpbSVo1xA41oN97fDfy2Qq+10oT5SeW4pF=+6=w@mail.gmail.com>
Subject: Re: [PATCH v3] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 02:14:18AM +0000, sashiko-bot@kernel.org wrote:
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816

Right, this is the one from v2 that I left. The window is the time
between the pwrite and the suspend, and the test fails rather than
passes if it's hit. I can retry that step when the truncate doesn't
block; I'll do that in the next version if there is one.

Thanks,
Christopher
