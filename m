Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327941;
	b=VCy97diSV8uXQzOhYeVLs5FhCS78MRfd+fjFs9QfOipARnRIe3olSdQY58x1iON+c4pH
	 xeP8h2TidmMQsw8H+QnmIdGQWbILzR7ACCeBO0lUpVOqUEBKU5G6RYMBB/cMIzIgfTrny
	 1zImVZbiBWwpRMkAoQW94fXvWayGGbu+Yhmymuq3A4RXjsOlElG2Wzf35dwgaj+Jay0fP
	 yGdA/kzcnJd5XT+iJjVcF8gwEfNRYjlZ8TAMOzKjEWVuB/0p/GV7fI21MHwLmTRGLv/ve
	 hjPwc8ooRvQMzk4fhPfsSfb1jv1YCZ0bGIn7SAr+Mksw6v/xLrKIwU5iZ6yT6KWtAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327941;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3uU2RnzCq3aRCCv7RdthJ+TohmVatRO+lcRyvI0bN/k=;
	b=azeXbNnvr5JNcl1c5tz9zHxV0gjILJgckArNK1zF17Fjh1NDox0pwXH+bmWbWhVIR1zk
	 IB12jkgNEIpvcIsq0fOUIvohZz+yeB9Xvn4U3kwzM74xhcoEk6CH9j6b6TABNwbUYsCdg
	 Z1m2vSEaO/EwnmDceoi/YLxzYvnSdKkKjatmkgjhj5jdEnN3T1Oh2xUpCyfgm6xTr9evF
	 O2/kX20c2lIiw1GUF7cdTiABI1vozC0oBmoeCzqrxq17PSbFBcQl/abotz9lA+sxoA7yW
	 jkAkc94S9B9CfAJXeJdZ7KmoWxzpVEtuc2LOuZR+iRStTqEVKYyB6fCjs3IMxA+Rbuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MXBOl3k4;
	arc=none smtp.remote-ip=95.215.58.198
Received: from mta1.migadu.com (out-198.mta1.migadu.com [95.215.58.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9E0606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MXBOl3k4
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9/PtkwedwmDs6Zr+y9KMUhDlbPoT1NnVboHdG2Xqkb4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797327938; v=1; x=1797932738;
 b=MXBOl3k4iF+VceB8OQ510Km/3kxcqWWwZo0HSUnxqduXMl8IgWbrW0j0o3jJoW+ymz1dNjkf
 CQ2pnGoKvMzYUSaFQU58VMh0BaQEWCI693Q2klI8KCOkomDdGYcLUfoAmcdUi2sB8cfr2jH9Yqr
 OFU19idzvtPxRzjTd23ezbBw=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 96479e06c4625589;
	Tue, 15 Dec 2026 09:45:35 +0000
X-Mizu-Trace-ID: 96479e06c4625589
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso6468e87.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 01:45:35 -0800 (PST)
X-Gm-Message-State: AB4q+uFpboDqSsOprBnH4zVrGJ5LEwKh+qeSMCTvZThymVdzIHMToELo
	04wWSI67sRHTNM8fZhatLeWKdTLXD2ciRnZc8SyI0iKJclqfo/JTqklnQn47cC3zaBuwXvEggIA
	JBYTHmCkMTUq0l05dc4/LI8SJznVllu6Yc0oVNx9l
X-Received: by 2002:a05:6512:3b24:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c53d90f1eamr89209e87.6.1797327934478; Tue, 15 Dec 2026
 01:45:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215091156.2373660-1-fuad.tabba@linux.dev> <sashiko-outbox-270294@kernel.org>
In-Reply-To: <sashiko-outbox-270294@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 15 Dec 2026 09:44:58 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
X-Gm-Features: Aa3M54qjt4beVnwr_Zw12NGG1YqZL2IckqXi60hNAlraUY1tlku6i9KOC_-7zUo
Message-ID: <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a pin
 returns -ENOMEM
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 09:20:58 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: arm64: infinite retry livelock on -ENOMEM in
>   protected_pkvm_mem_abort()

Intended, as discussed in v1 [1]. The vCPU thread can still be killed.

Cheers,
/fuad

[1] https://lore.kernel.org/all/axx4FRMNEwMseO3Q@willie-the-truck/
