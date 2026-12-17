Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542219;
	b=uepI2FeHeMPGtxEBuKOL3RadsPH7pwUMPMdwnTmwg8Ivjs3o7Z4Jn+ONlYaPxJ6t3lgZ
	 NXw3gC3Jg1Be+A6iaEgg04MAxxNHFcNHqMhzhzBpaupyKovXOAz5z1D8dRslSRqZF8uTx
	 6jtZeOI176GtB+FFSLI9tI15lCcGpy0ui9dsRVgYm0kVsMoqbwEomo59EEOgLibk8/Fvw
	 VQMMkiJzmp/Ri5yFEDbUJyB3u+6H3CA6VsLYsaJO5wuO5A6+VSDEovjMP9lKzfz+oL1LN
	 rdNakmRPJTxdbhMdAHakZO1fclHZEsYUSUtKyhRSH5w2eIHscD6XUyv/CKHzy6cbEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rMaCJw74DmduyDgyhf6M/h3jsz/MFWvqH2jM4jqk2cg=;
	b=FimA7Ey+ZOW+jqbHtg6/MuXKKhwDwITs8mbR8VOqzmS6dHmc+iD+mdjlVN+gIY23DsD+
	 euUg+hxPpVjPTdFMkV8Bi3SfQ3zpHOr9fNmp6qs8DQ3L3he8BduCLJaNMfejQR0kVy1C6
	 3kGNJx+CzEiWDSWIzxsL/QmqrNYy/ZTxIZn4DCrGgoS1TYYpxgqdBSZNgbmdmgd3rwZWz
	 SWoTvtcZng39kiMG/l8/6QBjjazBnBOQfyZEdWtcMog4opvm5x0Exdtku6uVEpEZ1tKpL
	 XB7EkolteWwVal4czb18Q3q0me7jwcskYhijY1yoIgCRN1XDH9BjrNenyom+NC9OBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnGCEsoC;
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF05606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnGCEsoC
Received: by mail-qk2-f9.google.com with SMTP id af79cd13be357-930f7b1eb68so107866885a.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 13:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542218; x=1798147018; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rMaCJw74DmduyDgyhf6M/h3jsz/MFWvqH2jM4jqk2cg=;
        b=WnGCEsoC6ciikGWNL4CXjs5DcpeosKU9Ep6ouj2scsp35FkMvRGmSX6y1VFbYEw/bq
         vMK0h7TV4CZpyvHrfkQgkPuQEO1Iyyy4UjNJ3cQi0X7UFIGrWv2IbVn6xS80cJsI0rjf
         BMz6jcSyZHHmAtzZBf/rQjLKf8huDbu/amxHFLb7P9wfVlT8DpnyvCkX6t0LTIZypyAH
         /YLpoROCP3WlcLk38oNpoi5JYMwn8RQNn8Whl1Sc7UXfYrpRd4dbEec9jhtGKdbOHeff
         6eZJ+mjssHM/6vtyYvAevPin6p+1HBqmFQiFS96PjJKJFnXEaBYMsFJBpuFyQP6Vw9yt
         qOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542218; x=1798147018;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rMaCJw74DmduyDgyhf6M/h3jsz/MFWvqH2jM4jqk2cg=;
        b=IaP6PtbJ+uR8XZqpnX0h+4tyK3DF7maXt5IREJtG+aZuP4IyCmb9/ZgOtKqn7XKxLA
         rL3eFSUMCfG2NhLBw1CjC6TLNMoazaMiHhGkGPxWTEMnE5f3zHHstKI5RH2GlglJjY72
         +nHQRhrrr02rG4/uDJDXD73xy8mMrsHFnb07PXsKIMKUAv9yyDsobOsjRpgqbz5bhTpE
         bky3Q/WUhz/O1h9EFBELsqn5df+3MecWWM2pD3FOrJWgKAQQEfUfZJAPTrtFAdOp8mEc
         EXAcBot7H0Qk+uNSI5c9OU94jkgDC4dqXWz+rKQs/Avku5B8tn0V6JsrmSjepOMJSUkC
         11hw==
X-Gm-Message-State: AB4q+uGz84Oc7YUnmYZBqp6oRIcyAMVNxpoXU5EE3HoJZG2l6FXpuLGU
	Q4kzo+WJWUlAbGfkK3QTmIVMvgaDNe3iBxunCeXout2v6+8F6olD/1FoWki7tKX7Pd4=
X-Gm-Gg: AZFdTZeMseUO/XLwCPfIwnCEuyBhhbl6i6SONvJW9v1uGEkWc81IYBhnVhMzLN4VvLY
	xkudt3pcAHpk0R30nvj4bDpnwEPiQqvLarxeCUFRrLWhiiB0gimYuSdeq8vZ5w2idsRja7sss9q
	WJef45DX/0+zyMRIux8eocihtT2DEMZ4D+yzKqdk4oGOTMHMweYuZgwg6Ye597HZD4nMpoJDq5d
	ECUeBOXr8oaRbDnkbPoqkOi5ccqaI+VwP4HstRMa2UC0LiFIQSgjcObXwtVqyuGowng0zQozdT6
	75ZRHMPc7btyKZKrbnxP1PsiTh8+gZo66CJaGgOghbvtNmNyVJFpnT8VrxFoDwlO2DCBRw9Ntkj
	7mY3ZhCN5V7lF8G5KIN9zgvdN3tOrYnp57EGw80SQ0lQw9TQBROfXPtFI7JhYHPl17B1ltEMTgq
	bCGGPiDrChSdGKPdNbQTGpaycDqOEaU/gfyQ34IRJ0z0uSrpRhKTTbTchlQFytVTBNlT7jXhb5V
	z5z3zYSJOTzXHJQE+4uPwjgMSL9EzPFQXmNuMYDb88pqMiUBLFWSmubs+j8Z7jHiPqNkO1+61V5
	pizCe2kT0OkX5UPA9ut4JDCB15Bvkt+xknedW+NhELC9rm1LdajcX1RTHUaGicKy9nkl+xIl+Yu
	O8S8VV5kM+nAZNOj5tHS0YremRRov9Zjb12QpifSwrRX6qU+6JLJtfm9cAQ==
X-Received: by 2002:a05:620a:414c:b0:949:723d:f7ce with SMTP id af79cd13be357-94f124d7970mr623718785a.30.1797542217692;
        Thu, 17 Dec 2026 13:16:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm290704385a.0.2026.12.17.13.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:57 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 08/36] bpf, arm64: Return to the landing pad through a BPF trampoline
Date: Thu, 17 Dec 2026 22:16:56 +0100
Message-ID: <20261217211656.3274108-12-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275761@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <e1fada2180bb50eaba86e6cb64b0da5ef026dc35.1797527075.git.memxor@gmail.com> <sashiko-outbox-275761@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:24 PM CET, sashiko-bot wrote:
> [...]
> Can the WRITE_ONCE() updates to *word and *w.word in bpf_arch_cancel_caller()
> trigger a false-positive KASAN stack-out-of-bounds splat under
> CONFIG_KASAN_GENERIC and CONFIG_KASAN_STACK?

No, for the same reason as in my reply on patch 7: the word is in the
frame record of a live frame, which KASAN_STACK does not poison. The
trampoline scenarios run without a KASAN report on a kernel with
CONFIG_KASAN_STACK.

> [...]
