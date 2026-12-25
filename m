Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209940;
	b=DvWEFQhG2VeyBuya4lRlazCUlPK3SJ4zkR7v4EXiWonBVjp7BRJncy39Woti6RUX7+P2
	 fNyQa8Mfd7vj+wlapmg+Mf5s5n3xIOjNLEs7h1pLAj2htCP3RMU/gBb34Zrqfsi/sPZxL
	 o5onhr+VA/5R2I1Cki6aEKHpbqfYmCuks9lCUgVBVR3lIhyeGEHvc/yF7uwP9DuoHszVL
	 ejMT0hq6ypqs+0Z4w3pyuir7Bk1xH9nkl2I7EbNwy4oSfnL9fCXmc0eG7szCYVGChmvKY
	 Jk++6R/ufA+/oThrxf8aPNbw4yWytOlSOP3dQ40gdkVLjXClQR35VyKpAXc1YSM8Zhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jUhQXg0Z6JHgvZKIjb6YX1b6PXgPbg6PXMeb3Lw8xNk=;
	b=zyh/F7ra8qiR/MZ05DsXVjMeOxXgpmXH6SHN/W+7SYro2nml7yR2exm2Hg/RWvIkKYUF
	 i8MOeGR0oE8m9pvRlt3V2PQTKIWCxsvVDaBw9IoFs/dHrbFutFQ6Pw+wT0vyaJZpcoRWO
	 XZiaS6nY2pkt1QfSGbhrPVXhusfKGUQyLzklM+U4vTAk6rRmV/pYWuA1uoqe9LfdXggDv
	 HlQVCjN3DkPDJ5J/ncW+vO/l7gqoft8tqU08vj3pHufqVMHycny6ZXHPVgLqjI03pcU1W
	 pDVOZtQk20Y4rFSnJ4v6BoYC370I2pAA8nCkyKwRCG6l0GE/YYe+N6mIxzsWjn45q7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CTR2Ivg7;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AC8606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 14:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=CTR2Ivg7
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so32319345e9.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 06:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209938; x=1798814738; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUhQXg0Z6JHgvZKIjb6YX1b6PXgPbg6PXMeb3Lw8xNk=;
        b=CTR2Ivg76YdjiZ20tVAmbYNzmTviyfQr4ay8HTfCrhESa2DcGVC7BgBIWuppETv44Z
         CD4B0oWuV8BBkfZwRGA8gM7oy6l9Iss5aJO3TMrgQgf3n39TMTk669Bh/tyKfhhtEu1l
         ukrNLh9gtyPbeDPPaGseYoRG9Au0O+hs/VjyJDhSaza6k7uJphAk2AL28aiebqKz9+eh
         /hUnWFc/iU9VhGI3yD8ZG0ieZb0TLEswcMZ7wzTexZzCHJxRvuvhpDyV9Mz7mz41VZCI
         sOODONn0vRZ6jyg5C1G5rtPW9dxNPpz3lPV+vq7SKDXqdbd0ZWmcyhbgOkbuDqoSSPDs
         MFng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209938; x=1798814738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUhQXg0Z6JHgvZKIjb6YX1b6PXgPbg6PXMeb3Lw8xNk=;
        b=xNVxNflwANCtQq5N83t2912fDZH5POXw9xYHfjXCLdI1XsrT+DlqlEYdBS+pQGVROv
         ZIeAHS0WsSRoaP6o2mKKhCeQVg9OZ3jAtngHWM0+NhesIMYWO457jQ47oq/hxYsdktf9
         jzAu2apSpIkcsHv0r6j38trV/ClF9/WTyCjZNFQAvtwXKcnB08dmF6onn3EVKdAg7oPq
         bCBDlrWkGN/v3ncCnOvbB8oPipDQoTUYHEMpmEOFcTWcTWy0xCVqWgDKr/aBFUfcIK63
         3R79q/VA3Zb2PKRrs5jvAVBR9G9Qgkr8itIzyYWM1/60N51Hm/Uq3ZOSCc3WH5jigGOr
         MsKw==
X-Gm-Message-State: AB4q+uEeecU88jGedGkWMHRmusbsQolF23mfJSnm9r66WGrj7KGc2a8h
	YeQBuVyEjtP1kuHh2CxTfY0jl+VCxY0kTE3s3Oa7YjcqUlqOUccR+GS6W5SwtGQ+s8IxspN/jZG
	GkDVp4T2lMO4=
X-Gm-Gg: AZFdTZfQ7p+gI4rdouI59+b7oiV7u3yxTp+xPC+G3OgFCG+aGWzUHMQjp/HrOfnQ9f4
	b6ORoE7LfMWCfcDhZkuLl96VmXvpHnbjueSmheH1lLCKWyQ5RmzNfoI7j5ka4eEU3uOrqXB1yBR
	Kvu4ZlBfEG1nkFmzYeojLJaVh3ixvUnk95cZRKuYryb0wcECB9iTXPP7jM3Lphs1qwSuav0g3vi
	Sr4oLkFDI4t9lBOsyC5JsEYkRkurkpK8IIjuQ9nTsU8Cn5je6daQKd9qH1Wf3t1Zi0bhLbQFiE2
	4cF771NI6JavxrtsgLDgd9kA4zTzp7i7WJ6+/S77bRDp0Epfem62XUdXa5/4+crEbwqBGpXBT0G
	ze39MDg2jfjITYgJgsaUPdCEWmCXmZujVpcf3NpClaAOiDI3AmSKgu09CQP5F2Zkh3ed1w4rufz
	dv+2huKD5M1XkCYbNpgo5d57pfz1dYcLXv01sKAtziJHBcQ6TSpOzyevGIBuD80+B+BJrsofVoZ
	OJCC8kiCNKwitbVf1ekCEjtCpz5CrQHtmWQM9yx4M2mXZrto2rRpHOHdJbIFxQFXET1obIKk6EF
	zB4VdbLHfEuDheOxA5/82hUlHsueJjOwQSKlwErcukUlcPhKW/wKSKRmh6ELtt/I5uh5BLZeOYi
	F+dzAvgPUi+TsJgJBFRGcMzawcE34JNL7GchrZilcz7t/ySuS//fO4Jj/bzmvZ5KQ0b4qdBl6oQ
	NzC7s3mf62MGRzXm78FWPmFTvh+4Ad5OR0fcf3Wu3q+d/hb+r41PVmwUG2og==
X-Received: by 2002:a05:600c:a46:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bdcf895fa8mr196707965e9.10.1798209938254;
        Fri, 25 Dec 2026 06:45:38 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm225296445e9.10.2026.12.25.06.45.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:37 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 03/15] bpf: Compare packet pointers with a 64-bit jump
Date: Fri, 25 Dec 2026 15:45:36 +0100
Message-ID: <20261225144536.26517-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288281@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-4-sebastian@sebastiandrazsky.com> <sashiko-outbox-288281@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Can an imprecise early pass poison aux->number_jmp32 for all later passes?

Yes. v2 clears number_jmp32 at the start of each new pass. The new
selftest jmp32_slot needs that: the first pass loads a number from one of
two stack slots, the next pass loads the packet pointer.

> Should widen_pkt_jmp32() avoid mutating insn->code and aux flags when
> env->path_sensitive is set?

Yes. A program loaded with a loop of 4000 trips and was refused with 4001,
because the path-sensitive run came to the jump on a path that no real run
takes. In v2 that run does not change the jump.

> Is sub->proven too coarse here to tell whether an earlier main program relied
> on this jump being widened?

Yes. v2 has a flag for each jump instead, which says that an earlier main
program came to this jump. The selftest pkt_jmp32 has two more programs
that share a function, and the first of them does not get to the jump.
They can be loaded together again.

> Can a later main program silently revert a 64-bit jump that an earlier main
> program relied on along a speculative path?

It can. In a test the final code had the 32-bit jump, and the first main
program was checked with the 64-bit one, on a speculative path only. I
have not seen an access out of bounds from it, but a proven main program
must keep its jump. In v2 a speculative state does not change the jump, and
the new flag is also set for a jump that only a speculative path came to.

> Are widen_pkt_jmp32() mutations rolled back when a speculative path fails in
> do_check_insn() and is dropped by nospec_ends_path()?

They were not, and a correct program was refused without CAP_PERFMON
because of it. With v2 a speculative state changes nothing, so there is
nothing to roll back. The new selftest is no_perfmon_jmp32.
