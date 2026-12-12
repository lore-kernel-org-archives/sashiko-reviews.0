Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069080;
	b=Lvcf2umDuRv71W+XXBgLwJBA65t0ilNGAK4U5PxxqcmfLZOcQ4B+sS6qkVI/8Sz2qUFB
	 4iBrwEMTdxUV2Jot/bYt+QTOPiyPwdgRvdsYs+oX7MMkkyLQo4w9kf/KQ/2OXdXZozDGP
	 vdqZIOHFQdNUxctyu2oGAyHK/rTk4hBQPdS4MDLmRIjTXPcyoSg1tSaa+06y7hfoK6Wxq
	 Iz+/lxHcZYRIbS+a05Xw4lygO5ayx8imiOzyXnnJ2FBHziobVKHnuiUi24nEhPMRH+GlL
	 vkrWKd/e7reJkxqwOUF+BtWhO2ePaDhFwlo0kHndUStM3Lk0YfDqZsns7OY8iv17ENA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069080;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SzlZuTb2fwcubrR6uSHyRoc+E5g2lWKewSnG17/3I0U=;
	b=0FGZXAsbZHIBLkCyCRTpxQDeLzcNMCmXzaQiCRCZq7EaRhZ2pPdGQusZucY8t9cjDB00
	 bgQXcwfbhuJZrWGgHxIKqmZ+biLOJuEhgVGsL+BNiglwprcDQGg1k04GWK5akrIfMoYpV
	 mF5DNgym2yZgyl5H4f5qx2sN47WhpCX5eS76IAcjCc7SMJ+2m6kaC5xDIRR0a5uK+eRpk
	 BbnYlsAXbZvNMt1hCRDTjMFN8eaTCa4c+4Qig7pSASiz/uq2/lyueLPCfy+1HpE3UUpkf
	 E6aFCZaB2rVmC60fOQh2VjpYEaeoejGOk31B5C97bgAGlyeK+rjgMzd0xQCtR4IPrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoFPVPni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09357606A325
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 09:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoFPVPni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C95C1F00936;
	Sat, 12 Dec 2026 09:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069079;
	bh=SzlZuTb2fwcubrR6uSHyRoc+E5g2lWKewSnG17/3I0U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XoFPVPni2kj5Yl6dYHSOA82Qj0cqhgwFbwBjFZSJT2rHbB9OfGCsQTa4PWtuMCStg
	 Zj1aqfQ6yrVGi0QV+H0k2PSV9Z0dSlnvbxvxU/MiIjxSaLh5tNABkFMvWO/WZQ2R3F
	 YEKfIPm2li6hfhA1RJzmMP3Wg8rDMZsbCM3A2eU06y1d8BO2m06Q/cxeJSGhRVE+ml
	 NWhSU98wEhR3G8UVlrzkYcNj0dApS6G4YHC1M9H2OxnQenWT/Q99tWWf/IjZSX2XRO
	 uXIBJm457LWjuzY3dw8Xsg4/BWSSKnC3ZMTYIgC97JppaX+kifF5JLgBuoFeNGO65f
	 letNeryZHaBYA==
Message-ID: <7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
Date: Sat, 12 Dec 2026 10:51:10 +0100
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
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
To: sashiko-reviews@lists.linux.dev, "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
 David Laight <david.laight.linux@gmail.com>,
 Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif <usama.arif@linux.dev>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
 <20261210134202.1595683-2-nysal@linux.ibm.com>
 <sashiko-outbox-263549@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <sashiko-outbox-263549@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 11/12/2026 à 14:44, sashiko-bot@kernel.org a écrit :
>> @@ -163,12 +164,14 @@ config POWER8_CPU
>>   	select ARCH_HAS_FAST_MULTIPLIER
>>   	select PPC_64S_HASH_MMU
>>   	select PPC_HAS_LBARX_LHARX
>> +	select PPC_HAS_LQARX
>>   
>>   config POWER9_CPU
>>   	bool "POWER9"
>>   	depends on PPC_BOOK3S_64
>>   	select ARCH_HAS_FAST_MULTIPLIER
>>   	select PPC_HAS_LBARX_LHARX
>> +	select PPC_HAS_LQARX
> 
> [Severity: High]
> Will unconditionally selecting PPC_HAS_LQARX on POWER9_CPU and
> POWERPC64_CPU crash Microwatt systems during boot?
> 
> microwatt_defconfig enables POWER9_CPU, CPU_LITTLE_ENDIAN, and
> PPC_MICROWATT, while Microwatt lacks the quadword-load-store feature
> (omitted from arch/powerpc/boot/dts/microwatt.dts) and does not implement
> lqarx or stqcx. instructions.

This is wrong.

Microwatt _has_ lqarx and stqcx, see 
https://github.com/OpenPOWERFoundation/microwatt/commit/4b2c23703c

Christophe

> 
> With system_has_cmpxchg128() hardcoded to 1, kmem_cache_open() sets
> __CMPXCHG_DOUBLE and SLUB executes lqarx via arch_cmpxchg128() during
> boot, triggering an unrecoverable kernel-mode Program Check exception
> because emulate_instruction() rejects kernel-mode traps.
> 
> Checking a runtime CPU_FTR bit populated from quadword-load-store in
> dt_cpu_ftrs.c and POWER8+ cpu_specs in system_has_cmpxchg128(), or
> excluding PPC_MICROWATT from PPC_HAS_LQARX, would avoid this regression.
> 

