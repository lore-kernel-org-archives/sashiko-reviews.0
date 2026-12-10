Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905169;
	b=tFTKtZKBRj1k0jfeA49elnEzZSI6TJzRlO0Sq82kb6XLIKFTwVwFqvQyou8OBv9ehM2V
	 c5a3WEZyGOH96hV6svQDQerWN4VZ+SMl7bk3gHVCDVvu9XyEqFvDnagI6gYOiJx0MrHdB
	 m5b8DxzOzfxSBDFu1EnfWoFZO56BEQjMBFp8w0UM9ar0ZSFb7qDJPOwK/Q5a0O9cZONJ0
	 cx3BL8QDMDQnWZ6nUrEGo7wbnNGkw29L1OtF1DNMAUXY1nfk3iqr3yPK6VCVa8TTnSwHw
	 nAe6nMwZYkX1qSfc7rhMbJd9gII1zleHBDpLRGEa3SgNGpsFrZPn4wlN+kuxuf8/hNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
	b=KnP7zZz3y7sjFzPclLClR/sHH7jUCWUp3+WxS/0BOZvBs2zsHBSbrK0Z7FNutl8CBBdi
	 WGrnghMY0aITATn2TJuj5Su1sXMsswNGeIlPj6h4ZE29B4sLDL15nLbxFUty9XxCw8f/n
	 Iph6O/HRgP6/vJ+m5RsF7bb7J/mvPWrIpoZ/zfDAgLUvsHIDmyeMxA+tUerLUhBAe69hf
	 rp9oOgM8yC7TezxvpqEI+xrWTlORLRcz6tPdiROUL3FrN9gpKDtmQQL8ImUcw8vVRTgAA
	 C66kKLIwgy99PfuLakEvXwU3aXeuPevsAdxUiK9XBR7I+mWH6+w5PiUpwn2/NNAxutA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPjQQj2U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF5A606A336
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF5A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPjQQj2U
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04b676219so3800125ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905168; cv=none;
        d=google.com; s=arc-20260327;
        b=s2GzK95N+wM41jcbRz+OeklBUgWT4keeTZ8UZEz0JWkTnTZlcdW0CW/jiSRUAbP75f
         GtYoNviL53nOKishf89StlLCCC3VpwF7Y9dVKx99k1BHD4bd4vjfmF3lTuS9GyrDWHaA
         sJSE8X47WCFbmUVXESAQmHbwI09te4vAcH74CGQWsSYTv2chcoVLhacnlHxz8dky9bmF
         EPZKIB6gw/zcsZhj6fTocrekzFwAXmWJegqrmb3Kzy4QfL+ldd8GX2c2XAtJ9NCJa6so
         /DyP8/Cewb0yMt4Kv1jzn+eReNeAonlPAqISxz1OUj5dQbsJmQGi975RJDuDtLeGCJG3
         lnOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=f2Co/f1FMfdSZXsVOij1sKVk+bUDFAkaySHYOPQLfPJxAMcm05uoPs4efo+q0kIddv
         BRNIJJGWPUysh2paKTKsrthBFpbPut34zYNZGPrdE5EJxT9/8z0pQ4RNFkYt2zEMCmVe
         qrR8Z1nVr0XvE7mGWh5FJ/dn2OU0RF/D+2Ui9j5HvRcjs1+Ia7aVR72NMtuARElZDVqi
         PRwcaNbPoNnvEdP2Bq14846sKoMGcx+fBx7QjaayVDszGlZrcrXkREEZ+cODx05YWuYp
         Xx9a4pqlLTR8BUWY1F6lf9/ZTJzKzf7TKXwOWMNs/cFZGErQlWLtcNixAamEYZRNktq6
         7IpA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905168; x=1797509968; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
        b=yPjQQj2U7xTQ9uBZ3XKyVaxj+Nh/ZtXety2mSPjwwOAwrNUhiiraAzHZcxzvwtmFmx
         V9IO2cSrc2aiL7x7myHNxoIh94KrdRtg76OvkLA247IS9dM4JOg3pRCBa50P3mDRtFHq
         tV0FeAoGEVeVFZ7fR9s30ImuodJDlnCtFdK6nG9CQt2eNPJZeKNMyyrDMQAdMwquHja5
         ssvdCvbSiPITFC/9hN1Z2fhmESCmA2FMxGm8WXvSKojEh1jK/VVB+ZdAVRyXjRAf7bIl
         fxPro0JvzeOrc22ActXUnQTL1dihDATGLL2dIWDTeShOr+zxzn7WmMrJ/lkm/ymeZdWP
         aTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905168; x=1797509968;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
        b=HOt0ZYY1rXUIUZcBlA/f7L1zUplrLDijC3tR0kzW4gXXT9SIsM149RnfvzHVqrSTct
         Azye19ggWJcCoAfoiCl7fDnnq24YGd3v51X1C3waDjxyXi/k5LgA5ODjfqqu/KnNoZub
         U08gkuHuy/Xdl3vcYt8WFtg/CJoQbkeegcwQ43OiJOBDwighbC0er3Ob0EFX+/dYz5Ik
         N5fTdnpFF8sXm5OjXafsv8t69Q0MSho6n+gFZbXxfulREruHSQz5YanJhEujnVLktn2y
         NM9BIi/BCuCz9HKdHHor/IcepbxsbJbmX2ilPsufLFzekxtMH2TNFPv3jW++sIEOV1eS
         qGnQ==
X-Gm-Message-State: AB4q+uHSiv8uN3P/yt2/QBRFvJJNni9V/rmBB9S3Bbshc3aZ5dW2qm3f
	BKuDWrYPxy16k3uVMNdQPzbJs1t3e5VWNmrNsVlsgKzDOEgZrinEwqCdOXdUVgJ7lMciUPdrhr2
	NCEJ+YSpFeoZ7UVLPd2cmsclVoMfJMhG5hx8O
X-Gm-Gg: AZFdTZeDlw+GvSVKgGK/UZ58F+c1BbSH8pFAM7+XFWkNrOakFDrrO0mtgtu3lPzKOy2
	NjMUW7VBFVeZ3yojQ1UtalEmsAD4gNHitA8bwJpzdFguY1Y2NtSbHLXaR6WUEQGRzZWZx1pw9R3
	B2NL7NjL6uMe174bNwN1Xcy/MZj7EeuKW7TaMDZy5cYnn3aqEgygqiizQsCvIY0W4lmOS5PPLtm
	8UWEKM8doleyNioxkcp5toi+WFBpGE9eFOspcdn/48IU31Q5Vbs8ErZyumN+9aQcDyQQdHu3Ms8
	aw32T55yBlDmM5VxDHecYYLZ+8G7mRw4AHr/JFjSIj/Tj8xCSX+MtMVGSDdksUtRMNSA06h+sGO
	liiZgSxCsLnlwq16TblToTEqZsk6oUgT9eM+fiVFyFZXvKsT/HseBmqjkwJEygKDqNCTL5Ygng+
	cqk85ZcUR/AqIjas6rS3BS2moXEDX2bABanjdviw8EBOQQmhf/QQ==
X-Received: by 2002:a17:902:d54b:b0:2f0:7e65:bf0b with SMTP id
 d9443c01a7336-2f42c57175amr65159305ad.24.1796905168153; Thu, 10 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
 <20261210114805.355101-4-phucduc.bui@gmail.com> <sashiko-outbox-260966@kernel.org>
In-Reply-To: <sashiko-outbox-260966@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 10 Dec 2026 19:19:17 +0700
X-Gm-Features: Aa3M54r_VEEQrTSijlaAHvZi4HYlSaAkqqvKxbGqD2UgTEpQOEPDGf8L0sYnh24
Message-ID: <CAABR9nHTJHAQJGsX_FffhkBasPXqFkQiLYaZuk-4bnTu6PVxeA@mail.gmail.com>
Subject: Re: [PATCH v5 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can devm_pm_runtime_enable() leave mmACP_EXTERNAL_INTR_ENB disabled across
> a re-probe?
>

Vijendar Mukunda pointed out that this register write is redundant and
can be dropped,
so I removed it following his review.
