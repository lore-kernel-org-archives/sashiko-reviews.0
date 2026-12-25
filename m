Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209922;
	b=pGmx9U3i7URCqi+yLm7YTFRtfwWC48z+Vn4rybVc7fhWAUIKFMM7GQn9IQs2xcR87zYu
	 Wl4cnpGU++QxmGWTQfEvTD2SyVedBQ0R/Lao5VSR/BJ9c1O9bN6snCpc0pZa7qk5Ien6k
	 zYhKdzqMogKP86EePkklOHPD672uRbL0YN7YinOwcH5e/EZaQfnUfZ5rer2bjb1Qn8dfu
	 49Q/UII7514I+7x/X+MRs9qnlp9QpIFIN9Jq/FWqQfA/6mRNcrnKB3HibU/EErETIUquE
	 QdvCd/TTldRqerSYFOzogr46eanSJ8D0klb7Xvt9UsldLVr7+RA7Bg/jCPbKkJjWlIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p7l51wHUKOAyXlpCHUuUHCJfvq0XXM34TSG5/3MamrQ=;
	b=VEX+GG5SApfIt6kXxkwYBRHNdz9mbTnJcBNR5ixye8yZu65Ffrodm7K2batsDq5VblS2
	 PllEz2JCEe0YjYdaRuPaGh+a+YDvHOu8/hWCFsXOlB/uUkmJG2WCY5plwNYyqhvH1+1de
	 ovUNwQJCWCRYqRoX7T5oLpPH/Mq4QGtsN1LGHq0g17WYaU0/z/8Ze6p/22+2p9pRFnQ3W
	 DMIzdjaoPfMkD9bCLSCh4J6uObfeFGFdLZ2r7Ff1VUL/fgRAnvSz/xWPdgjXmzGadCxqk
	 6deAj5p0zTNBJycAvxiJp5Ljh+orwS62E0onqTNj01hsi8WlBesRt5SoXkwBhT2xUow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Fq15uSiT;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4DE606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 14:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Fq15uSiT
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso386845f8f.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 06:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209921; x=1798814721; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7l51wHUKOAyXlpCHUuUHCJfvq0XXM34TSG5/3MamrQ=;
        b=Fq15uSiT05Y53dgeRL/kTPCLVhqQPBsBIlGkY3mTc2aGimKUC+GthpAXG/zYBOHPNY
         c0O0YF9thF1g0+Dd0xGGC6whRHRCWN842iGoNIafs3gDihDwt5jzQCCLSYMVKDWQnc65
         KVUHVR2lKwk6XgryklUOhF+g/OvLiHHuW0Z0e+ZdDHkd0x1xTqbVCZ4NTN4FBD5ajU9n
         5urpHVQiwh5BQfSTlqeNPu1he7DtjZnu1+2iQsAsDrRwRd6zeylM8F0nC0mfSwek0qE6
         UetXEgRraHWlgAv+SWKysjYtio9vYIc3ick+0NLGXr3sjZWoYwcPsXB4RQgCI72sZB8+
         SCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209921; x=1798814721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7l51wHUKOAyXlpCHUuUHCJfvq0XXM34TSG5/3MamrQ=;
        b=0XjWzobhnJIMuYAL3lt6EzCeXZiVs+s8jtTU/9rl25LPOK01mPavLFmTtIIRCaXM2Z
         BkIV5K6/uhaHbg7wQ9kC8DKtlSi8CymNSY/Hb4nPoDjnzFFVFj49YZHyDAHzJWkuaiBz
         jN4gCeD/HrF2qHDL4UTQCxF2zFxfLZjq/iMfL7sZ7kakDXTAS4if6IsSo3ZAzsWHdXuI
         2853uCPKHOVIfHRDGiteHe0EQC5TbiN3EueXyDVA11XB/QG6puBmsi04o53WWiSOmtBd
         s5lkFehoSf60KdHi+nNgdWiGBcqO2YQarOKiG5xeD35bafaA7iPeLM2mPiFNqeoL5Bvy
         fPow==
X-Gm-Message-State: AB4q+uFZ60mXk86QdOc5oAnD1KhPhYthzhA9cqiI4c+yjQOYJwhDH3U0
	0ADUzTBdb7P3+olRiqS88QdsIFE1WV3rjwmkrqO9tLtWbZqFY0HgqOHIJWipb4rQM1u4o97RFQK
	RGcIo00sNT8U=
X-Gm-Gg: AZFdTZcT0U/kFV6w88xDEtCbQXQPP10cPTYquQ0uXFTFjQRa8Pbe4rQB+HRMzT46Usp
	4YcPNao+qkesV0ZsLg9z3e8FYTd0JqUK/mv/DbS4BqhUsEiMH22hr6uSnRpJxztqOY33qYHGqLM
	FAFbZ+9yyOiSyr7MlIEV02iU+T2ddegkuPMVpKZ116jKluNCrkLTvsIe+Yo7Tiplzcr3BLlTJSP
	GwXAzY/qw7AKE/Ff04CBQojZC05acfEhfqBjXXyV4U3U1c0Qtxg+CxvTEN6cqZFLJ6wwX2remk4
	jgxfWvQL9HGbHIaUHKXtfG4CtT6ExY65ZU6Ncj0V5R3YRk5xb43ZJD5+nLggGIQ74KFw7IINi39
	C4BshR7lys1cCmCjW0FjW+kmFfFtHB/KV5ZrkuqAiPLTauSa09GqdavsuQ/1YKvFELqcScJgCP9
	omzP1XKr3lAfHU010TZSrCvri+K9IqW37OWwgmSk+wM7MuYYyE+Y/okQxAfZ/il69mfvbKOWnJx
	tqILhrQE/0HfXkyKyBqHazid4HaIggyNKP0oFNc18yTR43XOUlThkjMKR4qRs/aHWREIvyJek8i
	OyNNwotQkms33cIHv4CmQqFiuY6ibcHhWyKtci4VzG2a9cBdui1gAxQFUdK0Pb/3955vOO1OhJi
	jWwM/TxOyK3m68/qjwJMRalEOiSn7s2Iowz92m7bhnYUti6DkqSPZxV9g7LR0uretHK3/jEqmQ5
	/WYoiExlj3Rc1nmGNSDXbqEwaDcFWBJmxTV6BlZgGan/fdMoGDRpk1dKyTMEGjaYPO9R6utcEyQ
	d8ZpdY=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr20953232f8f.48.1798209920646;
        Fri, 25 Dec 2026 06:45:20 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm41191380f8f.19.2026.12.25.06.45.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:20 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 07/15] bpf: Relate two numbers that a jump compares
Date: Fri, 25 Dec 2026 15:45:18 +0100
Message-ID: <20261225144518.26434-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288273@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-8-sebastian@sebastiandrazsky.com> <sashiko-outbox-288273@kernel.org>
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
> Can this loop-invariant filter reject valid programs that tests_rest()
> previously accepted when the remaining-space operand is tied to other
> registers through sym_equations?

Yes, and plain C is enough for it:

	hdr = bpf_ktime_get_ns() & 15;
	opt = bpf_ktime_get_ns() & 15;
	rest = sizeof(struct val) - (hdr + opt);
	for (i = 0; i < 16; i++) {
		key = i;
		v = bpf_map_lookup_elem(&vals, &key);
		if (!v || len > rest)
			break;
		bpf_probe_read_kernel(v->data + hdr + opt, len, ctx);
	}

clang keeps hdr and opt in registers and drops their sum. bpf-next loads
this program, v1 refused it. v2 has your second proposal: the filter does
not apply if one of the two numbers is a constant minus a number, as in the
check for a binary search above it. The new selftests are fixed_rest and
fixed_rest_bad.
