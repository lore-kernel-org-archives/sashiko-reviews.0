Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112499;
	b=0i7fI/xWRVL9ebzXtWUc2BEj7kBl+1cWU8i3kydVf7hY1d4BKgGooo6L7l9SQ2WXPB63
	 90Jn9a94j9Le9ZT9TYe83h7usQIt0LI7AFSaaVymepvoCykEiggw4aLfzrq66Dix/5FWF
	 bDemoUPDfzKtqkLfsIhWaV1hJb6R1Llk74nu4gCe/eRaqefu+YhtHqwi5uHIN15b+Dbm0
	 BfEPR/LXKN5jNVl1DkiPUHPrw13inS7vLb/yrRZKuyRukxN6DWBBPO0RpBT1FwdHwRXut
	 5XG/DhQc9V3o1f3Mx3Judu9CYp13FYj8Ui7WlHuwNKvIu+CAzzMkPQeZC91JYsVKZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112499;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gPMCzbY0hIu1dWm17rqm/SfRqKLdpkkykwPeqsxdC4E=;
	b=rw5EOSaNOYPW+ow+hkwCj8lvvZWFX0sKNnDB6Giqie7pG3RU+fWdgbl2gHbTcJ393PrX
	 +wi/soR8NKvZad0rIs5yzZPBs+1XtXXGE1Rq78jQRigiCdIuHqbOJJ3tb61TpAwtfGbrH
	 uiTvb+aFDP8qaurFLZHU2Zxls5lWBiN+RnnmSwcL7pBZhD/RISbrYVKu2ZUsxI7a7mW+O
	 1BibD4yW6YHFV8aI3fj6u6n/xC2iQPHJuXEifKs7nM5DK+NDh8Qfr8cbM3ZH2nltMT2AC
	 t4JQb46rlwr1WOlZ+6KoOOQ9pfeNeg7lXilkq30UmdHKbnsDyKqQOdhTRFiRZ0vMM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OwdgKvXm;
	arc=none smtp.remote-ip=91.218.175.192
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50783606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 08:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50783606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OwdgKvXm
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=a9a6UwrNiATbVoeiPiwE3Gg0Enu8CZH+aj7a2kcysLE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112496; v=1; x=1796717296;
 b=OwdgKvXmVGNsrja7KzY2TJ+8ziqizwpN0HkNY6Z4FngO2zOR7HgiMGwgJhM2SaCgXW1mMzbU
 Xq3ENNcjdl9jtX7pg61/iD10HoAwjktoTZwZ7+79y9h5pzg8/nCvUO9W/zhPP7BbounY4tKUXmQ
 JzWs0OrFgiTOCeQyxM9BIxNQ=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8d186b89f7793da5;
	Tue, 01 Dec 2026 08:08:16 +0000
X-Mizu-Trace-ID: 8d186b89f7793da5
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: sashiko-reviews@lists.linux.dev,
	chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] LoongArch: BPF: Add support for exceptions
Date: Tue,  1 Dec 2026 00:08:03 -0800
Message-ID: <20261201080803.282502-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-234712@kernel.org>
References: <sashiko-outbox-234712@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On 2026/11/26 03:59, sashiko-bot@kernel.org wrote:=0D
> Do build_prologue() and __build_epilogue() also need to save and restore=
=0D
> LOONGARCH_GPR_S7 and LOONGARCH_GPR_S8 when is_exception_prog is true?=0D
>=0D
> In the LoongArch C ABI, s0 through s8 are callee-saved registers.  JITed =
BPF=0D
> programs normally leave s7 and s8 untouched, and any called C function sa=
ves=0D
> and restores them in its own frame.  When bpf_throw() unwinds the stack,=
=0D
> however, bpf_throw() and its callees never run their epilogues; the excep=
tion=0D
> callback restores only the boundary frame and returns directly to the=0D
> boundary program's caller, leaving s7 and s8 clobbered if any unwound C=0D
> function used them.=0D
=0D
Yes, this is a real issue. The JIT does not save $s7 and $s8 because it=0D
never uses them, but the C functions between the boundary program and=0D
bpf_throw() may use them, and their epilogues never run. So the caller=0D
of the boundary program can get $s7 and $s8 back clobbered.=0D
=0D
Will fix in v4: reserve two more slots below the $s6 slot for the=0D
boundary and callback programs, save $s7 and $s8 there in the prologue=0D
and restore them in the epilogue. The callback reuses the frame of the=0D
boundary program, so its epilogue restores the values saved by the=0D
boundary program.=0D
=0D
Thanks,=0D
George=0D
