Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980949;
	b=gz6u9h4cYKUSVjCZSAHXpiR3Nn5dGJ1X2JY4iCxYB6aXeFQHWirQl3H/8qJlq+tWrxi2
	 VEotTT3tfvS4FcfWIxSXtoeLD+S4e59detTBa0dPGt5UZP3y+nIrVv5qS/Sl0RfwJiu4h
	 IiSHdiCaQP55Lr5yk7hWPwoS524q4oWoZ1GYCDMTAt096m90GKjoZhcK0ygn4gwM4Cws7
	 i3f0aI/VJ4OTaeP2RKLfL81DQiQ5WT4FIXwNrc7n5MGKn91YEzaKKaQBUUnEXdNQwdJDF
	 xK+tJBQDzCAFkk3TTeU1sxNx4AEUh2PUURvsw7AwqO/0UBiL4dFjwzG22C3aT+Zdrxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
	b=G9u46AsQhLrEW7q+kxnW/UlgbC1kriBeV2D+Gnu12rndjtL1Bw1ZHNbgRb6ymqFOZqtE
	 3wdBx/QOSdj2AcnLErRajD7wHPxFSuR7KRpofCPWlLKuyDJ1muUHbmQcQdMKtl3E83KvI
	 HnNfoEnhfh/0lt38X0hNW9nKeWKGs+fBS3l2/9qsd3jtpkc/9U64SB/M3ZasESULQobPF
	 M38Z3PWkKSvZnUF65k2W5nJ0WM4DI6jkB05EFliKXnl32finCeFO6H5mnPsOePvRv95kg
	 J7owY03qG68p4LGaixBaW3w0BHtBDTtE74ZUjajN0NGDk0sh2KC5W0lGnmk7+K1YqgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyystmh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0262606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0262606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyystmh7
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86156cf8a7eso347397a34.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 01:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980948; cv=none;
        d=google.com; s=arc-20260327;
        b=q+B1Mi/Ys1TRMd8tkmzjtYN0Dgllitir7YLXtftEJmAII3+x+4qkdU5H7yYEjhMapU
         VCqd7qF/t21F+zhDsz0oC3c0IVVWuApJVtJEouqb/FzPMtlvJf1NTezkU9JXQmwBgUmT
         djM7gcWxQZPlOZJVMD8rIkt10jlwbvahfI+DWB/C4RIMvPsia3/x5GqHkPEF0SAWxSrU
         c2EyRcKIatPsFRDfMBTKK1mJgvJkjsKhUJ6I+QObLP6zd8uWfYk7VCCSaDL5iOmW6ZBJ
         WpOY0L6Wliupuq0t0aR+58fWUUqyjIxo1hFfGCVoZ0vZ8sUsIh5yXPcZhrrVMohQB03K
         RmFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=OMrirO8WOx7L1BBp8BDsEKnDXxOcTGpWcOqcPu73d62+OBjLtwyxZcZV6lSyDYAP5k
         k9z2i6IIL3HfbIa82IVdZu/fzVsgjK9G3+0n4biYDoCx26/Psy06Qy/M86lKXHfPwSQ7
         C8qeVb/+IImHU0dKwa6fwPxXUDCHFeeQHcRGq3M4fWTwxQlXS8SSwA1yBygbketolKay
         AZfj2f39W2Z3dV90Z7l2MXj/CXQcBXIgwJIXiydJvOcEWE9h3mANw9Tru7WWXedRWB+r
         G3nKP+DNEO3XfrmTzmULh6cX7tyw7QuZwKDMQN40w7crJsBhPI0qRntGayXJSByxJtVc
         f4jw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980948; x=1797585748; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
        b=dyystmh7XltwG6ESE60ePiGKqakb7/+r91DHXula+tTaidbQ4Igwff5U+/hPoJCrAx
         6hQR4BeU60y47+neK5PTLiXNWV66ckdOSgPTdhAdmE0Ve/QwPL7JiQ70yNxEnk/4R2NY
         nSeDglpWnB2FMTVZQFcq0kUFiXeEi1QHohIdy36ACcyj1X5pD6KZsPqMHQt63GlZLIUQ
         Y5vHIUm4lm1bkbvkDIuYUiE5hk6gC6Ssf+eCp0RfTRntB9ITL3U/+3V05NY1myoFeM3F
         Z2VWBDlV4iLzTPgF9PVDMEOo9Vtpgqf6Zhagi90XNMui7Ao1hyWmAAMeac2HRMsA9MIO
         vPdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980948; x=1797585748;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gd3YkXEhkOmOlgEfRaYq4ORaCa2YGkFNJCpq9AXRdpA=;
        b=iElCyaELoPgn+6k2QRia7TdtfH6dEfzJuSP8RiKc0PSiHWMaGGB0h05kVHRiPholfq
         h3Ie03Fz01vvw5axkOBjzJ+jadXaCkT1PPjGK+mo7Aal751f/ZZ+YNOHibeH1SDWLunq
         tQFTG01wKLrTjpv8Qc1YdxP+THLVGp78dCBZ0OP2ZwcXKibEet/A+qMHbL/Il6RUw1fF
         vTIhktnzfVEfeVA8dbq+6ItmSvUVEA3JJhUoXs/9gQaVIi73cZYa08Re1bgXHOWd61Mz
         LIwAMBhKL8p9uEMPmCDEi8F/7FpFVVuMu9nF2fhV3nI9dRU/ESMOXilmrPdwQXKOy0qj
         fw2A==
X-Gm-Message-State: APuU4Z/TsEbbEyCTOA2T80YU0AxYAK/rwhBNmis1bOCKkTwVyn74eGSn
	hUoPQ2LiNfiHq5qJpbNLDlHtNsBrO6zS4J4I+SqDYPeeAPgQo9Jkg5biqUsK69erEsgByt0gdLS
	HbyZocn/VOHSK/hdD5jHTmsVvyemEPyTQybtc0ZPYIg==
X-Gm-Gg: AZFdTZe78xtSXWOVim3lilDypfRRSeST979PvdN5HlQJ0fqWzfwHsedgV0W2sq1PRyD
	zuuqr5ZjiH0SvyQbG2p7cKtibFd4EO6Qb6vBBEAKIzPQNZrjkSrNWvYkEfhIG/pAij4f1gLyESZ
	EQLlPWVI5zRObLaRtiR0GVd5H3V7RQgAkC14yIxKyn05vg5w2ztPoHND1tY3K2V3BADqnB+MH9w
	Tm0dJX4hBANSeo2tKvXsYdG2O4Eg+k/gW+0T5Xx3RmCFcDf6p9hzoLzIQHwPZ4OgDepE3JP8Dkq
	AyUIR/2haz8QHsnk50/KBMdZuyeD4AhTek2CmA1lytu5n933xPFarb+lSMzdYuO5c+pvlI7d0kM
	YDtHQoO4a3jHKq07IliHe7HIqil92FxMUoXUpDfwy0jLY9KUrnNuzph2JhR4I0YVUkhw1vw==
X-Received: by 2002:a05:6830:25c1:b0:85f:6f:6c39 with SMTP id
 46e09a7af769-86460853311mr765554a34.13.1796980948005; Fri, 11 Dec 2026
 01:22:28 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211085720.3408761-1-dreamdiagnosis@gmail.com> <sashiko-outbox-262970@kernel.org>
In-Reply-To: <sashiko-outbox-262970@kernel.org>
From: Eishun Kondoh <dreamdiagnosis@gmail.com>
Date: Fri, 11 Dec 2026 18:22:16 +0900
X-Gm-Features: Aa3M54qh6SAf1n_lZY2BMySjiWX8cLBWcfEdDI_7sJmhX4-0gxR3F0Rj2qz-L_c
Message-ID: <CAMyJkE+gN2SaoREcapOAQ3cGoAe0QUcQLKekGyn06oPH9+FigA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3] bpf: Report RCU-tasks quiescent states in
 array and hash map alloc/free loops
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
You're right about the lock cost,
so I'll batch it in the next version; the O(K^2) part shouldn't matter
in practice,
because the load factor keeps chains short

BR, Eishun
