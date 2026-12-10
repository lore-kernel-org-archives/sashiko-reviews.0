Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898435;
	b=d9YGYaNlY51aAuRSTVx0tb2/LCEJuZfIMs+2KVwOFM096htYtS3QHI50WZ3QzrbiNqQn
	 YjjbwefAcX2z4O7lmZiGzmvcMmgfdzn5XO6kIIiEEfuPIee63FKXPN7Zd6+5AEvIcc4BB
	 5CppiNgTIjqiG+1+ze4zc6TuUb/nbaClyxpMkf35PvpHgcvS3JdiuFzHSvRQOc3hGbAxt
	 6czF5baP25J89oxq49vJ3qicK9rLfe664pvffMQ8u6AkdG8JX4shVOsMFCqQghbRZwyAb
	 n9ey9CxaOxEM+Wut9zjCdOSQRIwKAm01tKQUuIL5a9GFxP5haj1M4c50zCZ9tFCOsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898435;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=s8GDZAzUsqPYG88ja+fLOAZyqbEyrIV9Nk2RzciU6gY=;
	b=gui9bNx7hbZoopD4YebYISd3VF8AIrhCfyRmgiIflp8kt4dn20p7tVUAJzMSNSKzR/aB
	 x/+udHRYST7+kRMwiuqy50kRT3Qt5YV0YU4UvI+A6NGvJAgw6gud5bqrJUmRGiPNIKMl2
	 qIX1jWWvHXYHSODuvGto4HwxR3d9Rfk5CtzlH0NHo1HmIbS8XKqs/QyqH6nmWagch/pNO
	 nI0QV+egJSm3EW0XDKx7JHaSq7NeSfrPktkmgc8tF6OOhYg7dTyOoZocMPmOX36IrlLC2
	 ELbMaXJZJ1Pf3DPjjXyqqWcDUpQlFLqmvU3D3ooKgU2UApnQRQQMYAednJAjOJ6AR5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RZvPVJdf;
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59385606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59385606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RZvPVJdf
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=s8GDZAzUsqPYG88ja+fLOAZyqbEyrIV9Nk2RzciU6gY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898432; v=1; x=1797503232;
 b=RZvPVJdfLFyWrk3b1tzys2MXQXqIyol5ONzVMpcCMACa1TUgzDpVaOf0yqHHWeju3DohmAkl
 Eq7j/5AZoaWkFdQTsnBM61w4aEW/ho6neQZzV7f+9KVzer/hpBLkLcjErwFpd+GbdkGg+HsXwV/
 qOUSM3dm9r3HGu2/+Hc/0hqc=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ced7ca20d2641848;
	Thu, 10 Dec 2026 10:27:12 +0000
X-Mizu-Trace-ID: ced7ca20d2641848
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6672e87.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:27:12 -0800 (PST)
X-Gm-Message-State: AB4q+uF6mp9KC36ILV/plUMoDV2p26IgVhGFFK7eih+CeqtppjZ4gcnJ
	4B4pCcU4Evmq3P5KKwLvN8ytOJPgnBWYQ/HDUdCB02IMAJAOIOhheM6ZBs12Tx3DB6+MFsSj63o
	16uNFsP1JTMK4NTbDDgUiOs7w734R35XMmzAGcwl0
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr66581e87.29.1796898431067; Thu, 10 Dec 2026
 02:27:11 -0800 (PST)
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
 <20261210083513.2257593-12-fuad.tabba@linux.dev> <sashiko-outbox-260598@kernel.org>
In-Reply-To: <sashiko-outbox-260598@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:26:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzBi7tAPd0dakT0YzFAkAvhkN6XwkVzYmRTfZnRP4s-jA@mail.gmail.com>
X-Gm-Features: Aa3M54o7Bdcni7EhB9G_HW2GEZUyu9PCY1EtfEnJsE-GsliA9tVzdEfBRTw-mV0
Message-ID: <CA+EHjTzBi7tAPd0dakT0YzFAkAvhkN6XwkVzYmRTfZnRP4s-jA@mail.gmail.com>
Subject: Re: [PATCH v3 11/18] KVM: arm64: selftests: Add pkvm_id_regs register
 and trap test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:57, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Can this assertion fail on pre-FEAT_FGT CPUs running pKVM?

Right, without FEAT_FGT the read might not trap, and then reads 0.

[...]
> [Severity: Low]
> This rests on an ARM64 architecture detail that could not be confirmed from
> the kernel source: can DBGBCR0_EL1, DBGWCR0_EL1, DBGBVR0_EL1, or DBGWVR0_EL1
> read back any bit differently from DBGBCR_VAL, DBGWCR_VAL, addr, or
> addr & ~7UL (such as RES1, RAO, RAZ/WI, or unimplemented bits)?

Yes, LBN reads as UNKNOWN in DBGBCR and DBGWCR when the breakpoint or
watchpoint isn't linked.

[...]
> [Severity: Low]
> Does SYS_ICC_SRE_EL1 actually trap to EL2 on all hosts?

No, not without GICv2 compatibility on the host. The comment is wrong there.

[...]
> This also rests on an ARM64 architecture detail that could not be confirmed
> from the kernel source: with ICC_SRE_EL2.Enable == 1 and ICH_HCR_EL2.En ==
> 1, can an untrapped EL1 read of SYS_ICC_SRE_EL1 return DIB or DFB as 0?

Yes, where the GIC supports interrupt bypass.

[...]
> [Severity: Low]
> Can this equality check fail on newer CPUs whose ID_AA64ZFR0_EL1 fields
> exceed pKVM's caps?

Yes, it can.

Cheers,
/fuad
