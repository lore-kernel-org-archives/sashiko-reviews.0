Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100141;
	b=W+QixDPrHCQzIWUCnnc/dyquurZdGhO9NpB0VmzerhHRZmbl+ewgKJyfNRX0DdPzAqbl
	 tJmdbW2JP77b5ETxgq/HAYYvoX38io00aBSTK+IIp/Qn+KEQP09LYtZaDT9hQCC6AiAgO
	 dPUriA4JZ1YaiJyYGSSm9PYxaFX3Zb122m0GtQ4rRWTeBsFut0TSbOlSGeAB+IBO2cxXN
	 v6JtPCtUE/63JU6wPbam7xHMBo9Sh3L0BKN65/7nc1X+Rkr1M2Kged5kMX3GmhbgSeCe7
	 BYxG4AHMxmTR8Dp2HMscba3yYn0mCSC9HGMFVmTCC9INg/s5xU82KlqXaNPruznQQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=oY1SnAbunp9NpjAycjodgaOIJWTPPt0twZvhh6qYCKo=;
	b=0JgSE2lXhYKJ4x1ZO0YlUh8cM/U3tNwz3yrntwWFvE1LWtXgcjMlXgnuKUae5YqQtX9w
	 VCIsoJw1lbsw8C/eAk3BneQB20QOh171T72oeeegEI0jltBtcxBzdwJs16ZlSRTDhcN8A
	 6v57s/C3ka/DXFv+9Av2xii+OA06TGMOM3oWChJO0Ms7P5LhMZ0B5dkQd49Y2JVl2ie12
	 hWTU6fSXlTKQX/8EKZQ9bJ1JGqMVjhUVhv/K/94/zIKBMCCz4OwT7FP/c0OyH6yCLbN+a
	 +ulhQ32rdrp7qjd1T6NnY8Qg9cHaEd3D/QGQUXAGwjOnD6v0MSDP7RmVLdK2ePu9IEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/8Pyyom";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33498606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 18:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33498606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/8Pyyom
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1144656f8f.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 10:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797100139; x=1797704939; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oY1SnAbunp9NpjAycjodgaOIJWTPPt0twZvhh6qYCKo=;
        b=f/8PyyomASTFcfppLwtk6dL7gktRS0q0Lc1p85s7OMzJdqlo1GB2yOghXU+g/SI3ZU
         ieyOeYppR0vh7b204swnHdR2wsofTP1ahZdJ32+DNv4nsVioOfT1Lj7riY5g2p3mQUwb
         6ONXA6d6BC2VND/AvlqrCoopABx4pzH09ZxUTV4QzrnBEHvgfV00OkM6EC74Lxreh6On
         hvw4xqr+8rt3MHLoWlzQCcZU7SKXzHCoeT1jr9RtbJ1FxOUpSZnerdDYgJb3eoZbNTke
         rL2yTXMxEEdXnTjbt37amlcABUWOvI2YDNuNJ21QNXFnbTw89SCs97OCCHUWAI2faAAJ
         iNpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100139; x=1797704939;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oY1SnAbunp9NpjAycjodgaOIJWTPPt0twZvhh6qYCKo=;
        b=P1HkG3vAsQlKIvca/QLV1bBTAMlPmF+5F/JTFVCNzRPOhhJFe5N2q/7wYyUq3fcVxh
         2Z//9Nd75ANMWDJkAvvewB6k+n2QVe2rRNej/FngoMBYimLq0FnPPykPg+ZVLL1raR5a
         2zLcxhf3Yj4qRgZkUDE3GHwhcDWRozmagjCE6xBHLQN6V5nvuBc4ocT9tQ3wBHt3m6jt
         ZUdvNvGCukY29S43eZlrv81V30YmIfQguI+Tb61tcFwssHD+k+r/uA+JWZKmwpnIMhBM
         t9VJIyiWOpjPHUV7BbJ0wtStzptDz1sNBgMVphBi+af4WaFIfHpFgBa1cIvIRcIfjMWX
         LvTA==
X-Gm-Message-State: AB4q+uGM2m435RyN5E2mtnXRT9D0eRl5Hn69Kc5hTtA5Rz1LiHZwB1Aq
	TctPRwwIg/nAOE3bQiIwuXkAmIbzImyF4FhtXqRNd4EkgHK0jk6h5PXb
X-Gm-Gg: AZFdTZfpsJ9oHJak/ffBRiYHh0dOHkO7pu8K7bqpwll82DZNnW/Ec6YhSHOq0f2qWLK
	13VNHr23IDVSeCLulaFtOqFaljJ2scw9ToPuc8XbyqJNGof9Da5gKyk+pPy3EUgVecG+bMODE7c
	MXY6twkI+Ft/AzCcosdHN2ivO6TXmd2f5OqOt8OwzuL5PKyZn7syQlaUF7L/nam+a4myzmp3fCj
	vLUgE0ux2isluchuU2P42CuYxi5PH9Qe84Ug2NKtK4zzJ/paM1YvDaMfYyedJDEGW6VIPRXvZ2b
	OfRfgaUyuE5I9ojjoiPerNjh6rDu5IYJGibP7lDIj+D4kMZR0lTjXcZfboLo6sfOmyDAldRKiOt
	L6rP/zkjYPBZ8UwFRG1vlgRAziVcyp/WcRlHEVfePeoV/NMNIx/RTfnJNXG3gQGn5Vx93pxzuvL
	3GzvNXLSrguxnnlm++EnLW5bfhE+H3BWyHelB+12dn9vDRWX5Olbg38zYEOfHfZva9fGIH+ECq4
	ZcxdZSh0r7Gw69z85DzpM3qFVB818RP5mgGWte+AlYMYq56mljJDkOa+2nybYAOMRgg+GGyGwyD
	DBrgC4JmpqCMWz3yitGKc7VlPASWp8qScXX1KGcT5fZUX0EV4CvDxHjUDsgv5q9wnw==
X-Received: by 2002:a05:6000:45ca:b0:4e4:760f:5bac with SMTP id ffacd0b85a97d-4e4e5d305a4mr2421479f8f.43.1797100139532;
        Sat, 12 Dec 2026 10:28:59 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm13469199f8f.46.2026.12.12.10.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:28:59 -0800 (PST)
Date: Sat, 12 Dec 2026 18:28:58 +0000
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
Message-ID: <20261212182858.6aec2fb8@pumpkin>
In-Reply-To: <20261212102422.3cbc31cc@pumpkin>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
	<sashiko-outbox-263549@kernel.org>
	<7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
	<20261212102422.3cbc31cc@pumpkin>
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

On Sat, 12 Dec 2026 10:24:22 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Sat, 12 Dec 2026 10:51:10 +0100
> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
>=20
> > Le 11/12/2026 =C3=A0 14:44, sashiko-bot@kernel.org a =C3=A9crit=C2=A0: =
=20
> > >> @@ -163,12 +164,14 @@ config POWER8_CPU
> > >>   	select ARCH_HAS_FAST_MULTIPLIER
> > >>   	select PPC_64S_HASH_MMU
> > >>   	select PPC_HAS_LBARX_LHARX
> > >> +	select PPC_HAS_LQARX
> > >>  =20
> > >>   config POWER9_CPU
> > >>   	bool "POWER9"
> > >>   	depends on PPC_BOOK3S_64
> > >>   	select ARCH_HAS_FAST_MULTIPLIER
> > >>   	select PPC_HAS_LBARX_LHARX
> > >> +	select PPC_HAS_LQARX   =20
> > >=20
> > > [Severity: High]
> > > Will unconditionally selecting PPC_HAS_LQARX on POWER9_CPU and
> > > POWERPC64_CPU crash Microwatt systems during boot?
> > >=20
> > > microwatt_defconfig enables POWER9_CPU, CPU_LITTLE_ENDIAN, and
> > > PPC_MICROWATT, while Microwatt lacks the quadword-load-store feature
> > > (omitted from arch/powerpc/boot/dts/microwatt.dts) and does not imple=
ment
> > > lqarx or stqcx. instructions.   =20
> >=20
> > This is wrong.
> >=20
> > Microwatt _has_ lqarx and stqcx, see=20
> > https://github.com/OpenPOWERFoundation/microwatt/commit/4b2c23703c =20
>=20
> That (effectively) splits the opcode into two u-ops that get executed
> separately.
> I think that means that there are two separate 64bit bus operations
> done for the two halves.
> So neither lq nor stq are likely to be atomic w.r.t other cpu (etc).
> lqarx and stqrx can still be ok; a torn read might be problematic, and the
> first store would have to check the flag without clearing it.

Thinking more, I think the stores have to be done together (ie without
it being possible for the cache line to be stolen in the middle).
I didn't see a big comment about that, or anything obvious in the vdhl
(the commit didn't seem to contain anything major after replicating the
opcode in the pipeline).
The vhdl is tracking the arx/qcx flag, so I presume it acts on it later.

There is also a carefully documented bug in lq on LE.
While 'lq r10,0(r10)' is illegal, 'lq r10,0(r11)' is supposed to work
(that is the comments in the vhdl even say it should work).
But if r11 is 4k*n - 8 (in 64bit mode) then either of the two memory
reads can fault, so you have to read to r10 (high) before r11 (low)
so addr+8 has to be read first - which it doesn't do.
Instead it faults 8 byte aligned lq as invalid in LE (for any registers).
(lqarx requires 16 bytes alignment, I doubt it is possible to invalidate
the TLB between the reads).

(yes I can write vhdl...)

David

>=20
> OTOH if the cpu are never SMP it may not matter.
> (That may be true if the VHDL is intended for a low-spec cpu
> embedded in an fpga.)
>=20
> I didn't look at any release schedule - there might be implementations
> based on the 'code' before the above commit.
>=20
> David
>=20
> >=20
> > Christophe
> >  =20
> > >=20
> > > With system_has_cmpxchg128() hardcoded to 1, kmem_cache_open() sets
> > > __CMPXCHG_DOUBLE and SLUB executes lqarx via arch_cmpxchg128() during
> > > boot, triggering an unrecoverable kernel-mode Program Check exception
> > > because emulate_instruction() rejects kernel-mode traps.
> > >=20
> > > Checking a runtime CPU_FTR bit populated from quadword-load-store in
> > > dt_cpu_ftrs.c and POWER8+ cpu_specs in system_has_cmpxchg128(), or
> > > excluding PPC_MICROWATT from PPC_HAS_LQARX, would avoid this regressi=
on.
> > >    =20
> >  =20
>=20

