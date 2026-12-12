Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071070;
	b=unD+4/Vhk7H4ZxQi05pLfG9VLlYu+wq0AWZV1Gh2jjpjbRyG0/sg4p/Gs+sUFzOZSMtg
	 NnfBXjWPrxpfU34oRusL/h+hoPDrivYDJsD9MddcWFBs/xZDXKhm1HwTjDvHfdXwY2QW2
	 o1lU7ChYHf+GrcAZAuqoVJmEFiaM4kFUb9OYYRBjFA3XgHHiceld4rpE5lWn5B0bWgI3I
	 WTA74oHQmARknEoImkbxDq6BIZB1+WtNWWHOxY3TNOHKuRtyCQuGBolcI02H85Rh7jD5J
	 i9e+djdSbVQAm+s67bz55z6ji9BEwQHcV4jt25dUW/8WkrVFJnwBm33Xv81QWiaRIbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4hYDgYXC1exBraC7LExANjehlyT+I5zWuC/1E74QvYs=;
	b=1d38x4w8pJYyJhNg1UI63OneVrQtlC8D7L0G2m/vEGvKxbR7c09eRWx9K8biq7pwr5il
	 WuKqP9AJZhC3XOE6xDJQTuImNObEzJ92WuYhCePaIW/U/Yh9B9omNuo/7mbskHV8rN1t1
	 FpDrx5s+2cUJyHMKI7KbyONl69o7gg1IzjC/BTAlUIfmOHHK2S1z1fuCnZa18KwdallFX
	 S5Kwm2Sgn36KwauLSsqFMqZh0zDoY6jF7eKRPwnKLJ72jl8uc6XhKgH7moH69Tsy8JKQz
	 /BOmXBlqNuR4ZK2szhArGlhTHQ54F0LjXhvlAmuy+C4LJ2wbpMdS+psr/uXSmAJPliA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8neW5LG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B88C606A325
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 10:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B88C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8neW5LG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1098050f8f.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 02:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071069; x=1797675869; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hYDgYXC1exBraC7LExANjehlyT+I5zWuC/1E74QvYs=;
        b=X8neW5LGQXDgZPQOf6s284Kz/XGDXNc8qUPLtvkepVAF6N+vJg4eSXFqWh+NzHrmAy
         tiPbweHVj8vy4bnSe9Jl2LYQccIzGfIp3oSCi6p0fcylrCPmOIlfdC/XeCf0dsvEi3Xm
         Gdh2TxmRy1LLnAB3ACvsnj93Cul6juJQUsR8qS/bNqOjEqxpG2Q/iMrew71bQJJEORA2
         9UTcszHRd+C3ysz6AHnwISGkVxlxnf+bucxLbcN0+mfZ1pnyG7CURRT7hZATe+Njknpj
         XKx3vkynj1PMWA/MbGNivfdKLbMDxhicLoZKE7QNqqqII9yUbG6r51X6rSS41elCDQHV
         aL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071069; x=1797675869;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hYDgYXC1exBraC7LExANjehlyT+I5zWuC/1E74QvYs=;
        b=jgvRmNb0+5tNmWn/HMw+030vaGdH6uT1T6WU153oTMYfhtqdMOsoYKJVr7am8Z6AwL
         NaxfFUFSdRhGNKsFwmdeIcUzIFlZwuIY5QRIAZkDACOPuvrt208pkf9LgYp1HsdmZ9wR
         No10/v+tkeDgc9E+e7Q/IopFMo4FaXySR0ONzUslXGyrz0EDg8a3QH1tXVTgldDFqoPz
         rDlWv7C1r3EXMquQphNU3TRam35M96pZ/eNPFxTYYVB3HFigqE0O86/zF2HsFod0oaFB
         x7m/ESXjffdQIIZFWZjGAgbGH0YP/fjHQZgeKjm+J+KeTw8UIO0Imy61MemflRAY+bKH
         CnuA==
X-Gm-Message-State: APuU4Z9VWczBHvHt0l7GOAsylTRFFGEgqNo/RGb/mYllaHfwaKPSIl09
	18Qvc7xwkND0tNZqVthRwj08IRzgLXrihc7jWAl94p4rZIwV4G/Q+Do4
X-Gm-Gg: AZFdTZeGMO5CzjCp1hpHGUZh2c64akV6YW9X/JeUAQC/xbHpAGzAi18IjNolAibns5k
	iELRDQMRMx8eXgabxFI141d5x1mJ0sAtDY3KEYc7rNSxEYK1qepIuQ4c2Gn6pr4tw3DLIlcBDzb
	As2Eaeni34Y9Oa67oF9+dlh8CNIu6u5uhG7EpnjNZsbLHOxF75v4Bdp9pcKjIvXfPJiWOkhEgkc
	iteXPYcprxuH76XK2si8JSgNumD33+exq8fjU2wxlXKD4KdfnCWWWuY5DNt79csU5SM6F/INat7
	vrZNWqZkc6tv4xT7PrP5BN9z/oBTn6c2fBqWlMYcpgb9GmDEQISxllTTC9kemdu72m21T8CdQwk
	J9mb3KSfSGA9CfJjmJwOyE+QyiSjPKL+NVBlc2tSHaDocxZ5kFxjjsQK5Bk8TYUKGowA8+C6Q65
	ts5pEJfvrd9Gf8pfYSwhjc+qr5sdsBikiCEDGEtgbjZ/n+1AlXinuua04WzfOegUCiA9e70T75B
	eZM5gPfKNcQd17ow/tqdu1mVMhxGHuke6fcTPhVmBKF65pbD+pnsduC9bCczyiPkGotvM/CSGNf
	IBj2WnepysNPfLYukyqtjnlpF1Ax5jmC4U7LTZOSZaz/HwQkKjVkjL2V74yGb0eDVA==
X-Received: by 2002:a05:600c:b90:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc3681ea4cmr13683105e9.4.1797071068495;
        Sat, 12 Dec 2026 02:24:28 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm11685692f8f.22.2026.12.12.02.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:28 -0800 (PST)
Date: Sat, 12 Dec 2026 10:24:22 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, "Nysal Jan K.A." <nysal@linux.ibm.com>,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Samir Mulani
 <samir@linux.ibm.com>, linux-mm@kvack.org, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261212102422.3cbc31cc@pumpkin>
In-Reply-To: <7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
	<sashiko-outbox-263549@kernel.org>
	<7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 12 Dec 2026 10:51:10 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 11/12/2026 =C3=A0 14:44, sashiko-bot@kernel.org a =C3=A9crit=C2=A0:
> >> @@ -163,12 +164,14 @@ config POWER8_CPU
> >>   	select ARCH_HAS_FAST_MULTIPLIER
> >>   	select PPC_64S_HASH_MMU
> >>   	select PPC_HAS_LBARX_LHARX
> >> +	select PPC_HAS_LQARX
> >>  =20
> >>   config POWER9_CPU
> >>   	bool "POWER9"
> >>   	depends on PPC_BOOK3S_64
> >>   	select ARCH_HAS_FAST_MULTIPLIER
> >>   	select PPC_HAS_LBARX_LHARX
> >> +	select PPC_HAS_LQARX =20
> >=20
> > [Severity: High]
> > Will unconditionally selecting PPC_HAS_LQARX on POWER9_CPU and
> > POWERPC64_CPU crash Microwatt systems during boot?
> >=20
> > microwatt_defconfig enables POWER9_CPU, CPU_LITTLE_ENDIAN, and
> > PPC_MICROWATT, while Microwatt lacks the quadword-load-store feature
> > (omitted from arch/powerpc/boot/dts/microwatt.dts) and does not impleme=
nt
> > lqarx or stqcx. instructions. =20
>=20
> This is wrong.
>=20
> Microwatt _has_ lqarx and stqcx, see=20
> https://github.com/OpenPOWERFoundation/microwatt/commit/4b2c23703c

That (effectively) splits the opcode into two u-ops that get executed
separately.
I think that means that there are two separate 64bit bus operations
done for the two halves.
So neither lq nor stq are likely to be atomic w.r.t other cpu (etc).
lqarx and stqrx can still be ok; a torn read might be problematic, and the
first store would have to check the flag without clearing it.

OTOH if the cpu are never SMP it may not matter.
(That may be true if the VHDL/verilog is intended for a low-spec cpu
embedded in an fpga.)

I didn't look at any release schedule - there might be implementations
based on the 'code' before the above commit.

David

>=20
> Christophe
>=20
> >=20
> > With system_has_cmpxchg128() hardcoded to 1, kmem_cache_open() sets
> > __CMPXCHG_DOUBLE and SLUB executes lqarx via arch_cmpxchg128() during
> > boot, triggering an unrecoverable kernel-mode Program Check exception
> > because emulate_instruction() rejects kernel-mode traps.
> >=20
> > Checking a runtime CPU_FTR bit populated from quadword-load-store in
> > dt_cpu_ftrs.c and POWER8+ cpu_specs in system_has_cmpxchg128(), or
> > excluding PPC_MICROWATT from PPC_HAS_LQARX, would avoid this regression.
> >  =20
>=20

