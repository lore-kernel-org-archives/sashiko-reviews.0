Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042442;
	b=EImkCzUyLM/VJQnj+v1xI6RfA4Ei3IsvZzoPuybYJKlgAceiuNO/7AWbTHam2DeZ0UNt
	 OyzDCatcavHsYJoEKG7L/EuyqDW4Uq7+/7PUveSfkqn7rDyy/r555BzvqLW5HCW9ciFtF
	 LWpUn072GltGrkAtH4av/Mjv1yzkGVgnpcC3jk63wsOiL17+U4mRi9Iblr9Pb9b4W4iJS
	 Yjw706/ZgvtVU8QLBEn0v67uaCyrbEZkT9NyPo1YWq1KFRtW+AyKpjypHnQNvMP4kCNWu
	 5adbb0jTZNiodJwpPbmsrT75vRjhhfcHk3VawcWfSRLcCLq1MP80bv62KKQyzse5iFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H64IyL5CGMKncPnKe8wFoFvZ3XJpdGWo3ZYf7M+4PbE=;
	b=NfGatwl97y24DBp88tfgKorE0loSIusKlk04FN17pyzGmFoJ2021ky5nqu1H0Xj9iEUH
	 HGBISNoqqTWFA1MLmvt1VTaUeb97skhv4yLQXxNPdMDqn4sjAhxVxYj2aQUCqToRIqHFw
	 +0fXHWSNo50hvTjMCe14QeALOB342YRPbXwybKDSMqg5YQhujKiFO4bLtGNPq7VzEPEuR
	 Lme9N5iUmU9Ckbftnva6nLQLYbgPBEN+pjV12u44+D2iuFXBKJv+htyJ7vJwW3P/2S5Px
	 dKoqttvDvi1eIj9UC3cmhMMZm7lfp2ZfbQBI6ZjGJac9n/9git032pelyZTffy0bLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="euz2/OZ+";
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FA5606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 12:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FA5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=euz2/OZ+
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b315dd057bso62168617b3.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 04:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796042435; x=1796647235; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H64IyL5CGMKncPnKe8wFoFvZ3XJpdGWo3ZYf7M+4PbE=;
        b=euz2/OZ+07TEbylOPsnPEB7CgQX0PrkmVq/oCRZpPwP6fUyhFmUePt52XMoWF+wAWf
         h6Ppf3my19dhPh06NsxYeR4NRb4BG98CV/FAVf7oUVzWsEBpVlqMIZ7eFtwI35hIbCpG
         B5sjuM1LNrpVy3E18RW7LUisJfInUa19MImgM/vVFg8ijmRg25h5i7XcZ+LksZbLNk0C
         YxES4kzp/XM2yQzT+6ZF2WZ/gKVbC+ABHSyPEPonWHiTWeEFgAbLYLVWiSChYat3MeS1
         4lINy2puL/7K3kHj0lC9j01q3E41YTaCJgor1AFefktB4SzDJVU52eqMZ9plLFCgYnVj
         CUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042435; x=1796647235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H64IyL5CGMKncPnKe8wFoFvZ3XJpdGWo3ZYf7M+4PbE=;
        b=RB8FxWeLEvnrqqtyrmIJYTcH1tCRepJb+1fxBw4dyxVjFH1Q5groW2/lRhlyMcU07Q
         C37obrWP7iWa+r3G5TnMYy3eV+lINN8y/6RuzOp3qczBvBYXrg/LWAalbX7egrp072o1
         Z5bpNp7eo2m3ZxxiYCqD+gdixGtZYi3nwfCH6UBR3AWMhtp2dPSD4ssAmQmzpzCZWQdM
         DeztdfqORCQ+TU6mxZgOZN/WLfQtQllKg2PadWT0FOT3sOB8XU5IL7X/Rf1bw+NTcBTQ
         1fcjMn/vao3QYohnYv45pmBW0A4hz00gxormG2H8KdjwRsoYGyz6y7/i4fpU3oMaER0D
         zbpw==
X-Gm-Message-State: APuU4Z9ewJzdZdwt9Oq+4pk8z4Ju/pBKEbvZMOdiYenuBlAx2dR5BhqD
	lBtavDmSAx2ADIje43ZS7VZaD+mfe3I3qV0zPDZayZ9WJpPTN9Y6OD6nHG0hML8LdQ==
X-Gm-Gg: AZFdTZcWPWSj6JkEYtLM9WnU9SljTiIVlW5vY5qNA6JtFhbrTdsah7eqVHS1k5SNCeK
	ZYoXHNAZrO2vEdJQ2+Z45nvvPpRwMQbEUBFimjMZmE4pAFXSm+FLQPEaU3c31CLUffvBYjNHbYK
	Kw+FojEJ8mjl3V2IppoyMjGWHIyb6105Q4rgvJ7yYD1ZeuBSc0SO3DSjLpuuHT2fjJ4q6P2md34
	EJGOCjsH3t6fzM7M3eLEtkQclUMvQCrZufYQOIiA6HrU7t0ZJ51fu2236ePPIJOVRG1zl821HVT
	YS2x57MppsFrCbOwdCthfpZLYVK/Yfxn15PHF5QLotfu/Yn2hICL08HRawOl3PdabowhFiJRAZz
	aBzghsV+jdmUwdmtkwZDOtPRBdkFHDBu07gY6RmCL3DR4Es1uRKPeLj+bPjaady+OXWv5HrLuzK
	w2bwmN75K/w92GHqED0Ham+nn58KyxZBU3P48nUDm3pmaU9HFJ7d0XXGvvHeRA4I4T2nuvYTTWP
	HccC92XqQ3ImdVU397x5aC1pmoO7u47/I3heAtCOJm7lB+tojCmmrCVkv3zR5v2qNW7spmNZcY5
	CGDnUJ1RnVxcsZtX6aa7mAbSTzHqJwOvUSlOr7OZh75kGgRKHshfwgEh5X5bUJDah1sA5ZZrXqp
	UpE4BD35sVJ1G2+UmEiUHBECc2IWYcANfzoRuEaA=
X-Received: by 2002:a05:690c:29a:b0:8b4:d8c6:4d93 with SMTP id 00721157ae682-8b5204aab84mr136990267b3.35.1796042435430;
        Mon, 30 Nov 2026 04:40:35 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bc515sm131668367b3.19.2026.11.30.04.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:40:34 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Simon Horman <horms@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
Date: Mon, 30 Nov 2026 19:40:31 +0700
Message-ID: <20261130124031.2391551-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130122905.GD804035@horms.kernel.org>
References: <cover.1795143925.git.jjc@jclark.com> <4af45df52cdd96da920bc36d29bc341615bbe95b.1795143925.git.jjc@jclark.com> <sashiko-outbox-226601@kernel.org> <20261130122905.GD804035@horms.kernel.org>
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

On Mon, Nov 30, 2026 at 12:29:05PM +0000, Simon Horman wrote:
> On Sat, Nov 21, 2026 at 03:47:27AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] am65-cpts: missing per-pop TS_PEND delay in
> >   am65_cpts_fifo_pop_event()
>
> Hi James,
>
> This does seem to be a legitimate concern.
> Could you take a look into it?

Hi Simon,

Sorry for not replying earlier. I had been waiting for the netdev
Sashiko review of v2, intending to answer this point there, but it
never arrived on the list.

Agreed that this is a problem. The TRM requires a wait after each
EVENT_POP before TS_PEND is read again, and am65_cpts_fifo_pop_event()
does not do it. That is existing code, but this patch relies on it.

In v3 I will add a patch before this one that makes
am65_cpts_fifo_pop_event() wait after every pop, and this patch's arm
path will drop its own wait.

James
