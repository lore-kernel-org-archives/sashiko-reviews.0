Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619034;
	b=tinhyRvzV/84zGVan55KnqUo1LeuTupXy9ChnHYflwk3f3ySzLMDgalOjDYaZ73SZVdj
	 89hXbWIGdK5dWbGeP7WlmpV8PbP9uh5dOs/gbPTZtN9AkkAxFlkDq8jHVcFJ77F3ao/yK
	 bzjkyGUWlzwN34MBesL2Eiibvx9/4gxOQ77hEApOsbzon3G2RKgmk6zQkdr90s1AVDqeo
	 A3F8oPRV5J+vXScFwl62NVdmiGkVd5hVq09kwJTS/WM6CFPldSHrWZJpdoXn+tPwtCCuX
	 58nu/IPVVzBqJyx7Inl9C5rORBgrEZi6WgMDVFkb9dxhK8J1UXMvH6LzUbg/YrkieOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
	b=GTL/C7WmsYG/w6YWZJMAJ2BgCd9FfaY+CFPGFMXc4kxGeZ0jOL9h23FfuqzWiQtaDm7u
	 axqjhb6FeoYBNx741Ivu2l9r9dA+e3HAOeHgbBpyZylWkBuc3azDkIZvFDUXK8qLv8Ith
	 W4FcdNFXfdC1sA4B7j8/rpMyt0BDfYHwEAmGqWoV2lH+Ux9lR4DY2DbMtmz11qKWOZKPv
	 hxZ/ovvR/FoCbgfjmXqEWuJdR79hR1KJgm1H8NSxGO8IhjulRS02n9IwEHa6+pVO5VUQb
	 3rKJth/uNWjTI8QskVnM0+vl9o/GBtAovLKtLx49kV04piKkiQoG3DMWe0EqZiAsEfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rivian.com;
	spf=pass smtp.mailfrom=rivian.com;
	dkim=pass header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=Y9GO3QzQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91558606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 18:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91558606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rivian.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rivian.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=Y9GO3QzQ
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1408293a91.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 10:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797619034; cv=none;
        d=google.com; s=arc-20260327;
        b=P6sEpsyh7/RGX+FG1PEhP5lI/hB2Vp+6R726nc2Sl/NB19TF7Iub6KTl13/ReE4JFu
         Iit/Orrgb0gbCabem/TdqrBxYTaBJcm+NmsAq+6aSPV0Y4thJzcOJgAe7b/gGBbT+/7m
         pAVDxzJ4+2vniJRivPkzyanpoud01vlHmj9u04hNo/ua5G678GDpmoPhIKuVFV04nfZ5
         6SJEVdfluB9NsplsBtXKptcHF8dx3tzyfOd4WYLeH1+swsfJq0ZpEANKO7acr+5rjvF0
         xnu44pbO+LV+00Iw01jReqSRkcf6f7htHh31k8c/Kcc8WwzgRw1N1hRL1ZsbVFgUmkOU
         u0jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
        fh=LrM3G6RcmBZ425pLRY8E44TM1XcCb9gU9D3viVl1X8E=;
        b=rc62+wFDZvgjuHUIGpkbMEPO9RAFh6E95xgfuuQ4sWXy3MSpaLbltIqVEk6OK4y9+K
         18M4jbs9mAVWwZaW/xjX47/YHxpJs4WZNP2Rdj+rgKC9ctC2WwhBVFPBlg4Gg1YL/scJ
         KqKS+SJqiDZUU5gHFULGTQcZw2+IRYOf3qBSNkMISTV/ZZAOzxVSKUS7LzEeUC1jUmYi
         hPReodTWGOPrSK2Yg0fk23ADTBfQPdVD39zYQ7bkDAdHdfYzBfE9NO5BprmxW53J/wLN
         9fx+HMyahsy+OsoC8s/cwH5rZQmtojxtfydpHlCKJKlQuz9pzVicP+bdcq6dmsnb7O33
         1xIQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rivian.com; s=google; t=1797619034; x=1798223834; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
        b=Y9GO3QzQBdIfx4pacoXoRJHaC3y0xPpm2bNJ000pJ2FTCTkTJurh/mpjyKiLpBGU4D
         iEl9500FG1aJoZg7/Ao79K8eBkk4AqtgEzQnLYIVSxP1/bWEQBEAwUHSL4WY6fvjH/Qv
         6QzKpqV1NYzb/gz8sL1CS09i2hg/iH/nHdUbRYe02FRwj2fW3TH3xYtIrouYrMiv+I4K
         rXzcoFZSyrjI9OZxkq/DPDXmBmwjyh+080d61PtcvQ03CEYIqeL3psRpjKlpfkxNTeBI
         sVMtNwI8lfET7ZMS6M0vQbGInzd+kU88mSZ0sQzRU7XOQGOpVWTZb03dSHWNvNAFRCBw
         5hWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619034; x=1798223834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AbfOCRs3yUHwmVIuNU40tA2OyrI5Q+nQ+7YPHQ1qtHc=;
        b=QgE8oDxwylSgm3Yk8+qUf9hijM4CKS0RnPh3XdfuYtPg+o14DWZBKlUmY3ub4E0miZ
         q7A2pS1F4gvetwvSSCy/JCb1AXtUBX0GAGJCpCHxyCwfb3iIbEZb1NuENi8Yxghe4q0E
         UArms1+WBb7uZkMjAqdSZtvZyQ04gWbD4N6ZRYOwDf4KetI1IOhcEi/UlLIDrXVPkihq
         +SDpgah6jvRJNe9ZpAOBMAuM57KKeSXrRNuJ0/z1o0mylpdmaIKn//FjkW61dB/gSNT1
         VboH2SYTcjtYpCHmSGJvPro1UGlUv7cUx6IQSnA0IH47VrfiY1GqJh17tPqbq5tzic8r
         hFIw==
X-Gm-Message-State: AB4q+uFcweMBmRMiBVtdKc/67+w2ci2xC4YPIHHELEXMdYRiELa8UYfM
	hP05n4SVAjR+E39pwMctQ+Bxaw97t7Sdtj/czZ3ws3POcn5m6bM6krSR86ZFeAwTFj9crMxqTvO
	uHUDxh/zXpG3ueEO1VGuZmNyyEGaWLJ/KNqQqVbLgrQHS2Lb+jK5wnqk4yOCs4eFoyra8v62Rux
	XPW0E3EaYSNEbXzyUwQ2hNTOjK2DESqXnCd1S8K7n/2kjSaGkg
X-Gm-Gg: AZFdTZeVYiRGUs/TiX619G1HUeB5bJSlFpqRfy9ncHVu/e9iaa0UTD7paA1D0TdDW3y
	/B9zdRxc7pbmEtSj1qaXEs0yNpcjBA+YNCKrm+CVHJyb4PV3/B2kodcaenLyQblreoUN9/lvbSz
	fAqN6zglsm8gr6ZsDZ3i3I1k91yvFVqv+Wmpc3huy/k8TeVEH+G3FbPPHDZ5d2AbglmPLN965nM
	skablUzEmePzpOKwFYsaj0cT1XNdl3Gf4PDpASemrCnUumT+KGkT9+Cz6xoN9iAeu2Syfq0tt2V
	M3Ge863x6iVK11BFOoLyo4pulc5STSD4D/hTt86JO5ARoZvLgUGRGCFPs55nQk4b+HJ+v5uQNgB
	6icmwPKpCcC7R0dAs7uKCW9tM5c7+65529FuKcUtRWtnY4jTkh/UfAIqP0Uk=
X-Received: by 2002:a17:90b:3944:b0:3b3:b8f1:f152 with SMTP id
 98e67ed59e1d1-3b98f5cd9bamr2580994a91.2.1797619033739; Fri, 18 Dec 2026
 10:37:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
 <20261218-dw-axi-fixes-v2-2-aab5b5ae0998@rivian.com> <sashiko-outbox-276605@kernel.org>
In-Reply-To: <sashiko-outbox-276605@kernel.org>
From: Roland Dreier <rolanddreier@rivian.com>
Date: Fri, 18 Dec 2026 10:37:02 -0800
X-Gm-Features: Aa3M54qhlJ1nWMuG2JMHZz4Zcw3OOchwbnmSLnK8qQtnuToFlCSffAJR-6LNdtk
Message-ID: <CAD1QhiR0Gb0dYwG8-eRYp=ybbJWfXi8vXi2epFLekzW5cPoDOw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] dmaengine: dw-axi-dmac: Report failed transfers in
 the descriptor result
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> - [Low] dmaengine: dw-axi-dmac: data race on vd->tx_result.result in
>   cyclic error

good catch, sending v3 of the series that only updates result for
non-cyclic transfers

--=20
*CONFIDENTIALITY NOTE:*=C2=A0This electronic message (including any attachm=
ents)=20
may contain information that is privileged, confidential, and proprietary.=
=20
If you are not the intended recipient, you are hereby notified that any=20
disclosure, copying, distribution, or use of the information contained=20
herein (including any reliance thereon) is strictly prohibited. If you=20
received this electronic message in error, please immediately reply to the=
=20
sender that you have received this communication and destroy the material=
=20
in its entirety, whether in electronic or hard copy format. Although Rivian=
=20
has taken reasonable precautions to ensure no viruses are present in this=
=20
email, Rivian accepts no responsibility for any loss or damage arising from=
=20
the use of this email or attachments.
