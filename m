Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892649;
	b=TLINcuR0DmXdQqAweZJsZfXegbEmzzqDmtpsDOsK5COKABaLiIJ3RMk+LIzky/XPAvZs
	 qSb1tJjzstYGx6QXcragA819DfxQbuLFkZ8xv9lkxjWunm08YHBsZkxPgdLbi7em2BUBg
	 /4uyCnLbNfyPFbJLlhY6q76UbAIWPGqMaxs0a+CI5eYQ+DNn0HEAMD/H1xxo7x2GB2Em1
	 Qz9+2JkaijpmVw8fFbOWI/VjuNciHzLoPeH4f7f2pf6F7B+xgd6njh6GDrNoSRztw6aKN
	 02uz48bHuCZX/1odcYfHkpUvB5yltqcbj1F8hZyUc0xlMOWHZhSggZ1bAtOneXfnNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892649;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=27J+y7IvCIRk3GZHnOwGxqhmNz8VKm6LFapvNlEusX8=;
	b=xea9SS+PtANtq00NHpLRI+IEW02gj2Hvuq0+xF/TAS8YiAJmPWUBAwcPXXsyEzPtBvdn
	 4Qhb8nHZPlFbC0sL5cnF4JyXy/SISnhytF/hc5uGJOl3Y/p83RAvYxuebuRV+XNeJemrD
	 CcWGEENcKGnYbGmZsR3Exnfg9183n2kCse1VpllGunbqwUJbtWCPC4axw9z7RIaGFXth2
	 BrSSneBFILx3Je/0IWA7aPaSTMLo+1H0o7EUB9MhIv7HMo2lLqlELKRq8Vi4bXngWa911
	 enoSgDUJ7bEmuf4yO/CEoFx58s8KHv6Ua2CtXHGsL6NfbbYAqDvmK40VNTLDHNJ3PSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j+9zGrfi;
	arc=none smtp.remote-ip=91.218.175.89
Received: from mta0.migadu.com (out-89.mta0.migadu.com [91.218.175.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD72606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD72606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j+9zGrfi
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=27J+y7IvCIRk3GZHnOwGxqhmNz8VKm6LFapvNlEusX8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892646; v=1; x=1797497446;
 b=j+9zGrfi5Xjun5mpewnYW2pg1YMu/MLKNvbopY5L9bY/AWbbRR5ykxLY/dAN+sOrw6IAnNU4
 HlXKUbuId/6MPhLPH8cBYpSeHWTGPfvi6EG8vYyUu/bPDjQ/nNHph2Ws62QKJeDco821Ecp3nXS
 FICc06EJYLtRHLNNxKQm/pJ0=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2b24da352e2d701d;
	Thu, 10 Dec 2026 08:50:41 +0000
X-Mizu-Trace-ID: 2b24da352e2d701d
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6024e87.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 00:50:41 -0800 (PST)
X-Gm-Message-State: AB4q+uG4dhXrMVEwCka0oIFzFF1A6r9MsLA++jYtfLFyhiIgSIcDR0DD
	YYO92huoIkgI8us5zhoY32Elrz8BNqs4EIsJqtGS279/JTV1ZpJhzSAYeUIR+jzfC4j5DDBJE7+
	xIcRU0gCijmnv3Prt7JTmHxgw6eYjakEXHRuWXc/R
X-Received: by 2002:a05:6512:3a93:b0:5c3:a201:eff6 with SMTP id
 2adb3069b0e04-5c4e22f98ffmr57776e87.18.1796892640691; Thu, 10 Dec 2026
 00:50:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-2-fuad.tabba@linux.dev> <sashiko-outbox-260561@kernel.org>
In-Reply-To: <sashiko-outbox-260561@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 08:50:04 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwg25oERndxVjJwox1SAmaYyVWdMPydObu0XJjvDqW-bQ@mail.gmail.com>
X-Gm-Features: Aa3M54p0-ToKMY9zmJnuorcXj2nY108PBLFwZVLMSGOuYhqX1kJGsYAhYDuqWxI
Message-ID: <CA+EHjTwg25oERndxVjJwox1SAmaYyVWdMPydObu0XJjvDqW-bQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/18] KVM: arm64: selftests: Inject an abort before a
 vCPU's first run
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:44, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should test_sea_before_run() call vcpu_assert_serror_pending(vcpu, false)
> before kvm_vm_free(vm)?

Yes, the other cases check it. I'll add it if I respin.

Cheers,
/fuad
