Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668346;
	b=Y/6wwd8ZoEWaYVSuGBlX9JtBjSYBOYcR4WdYh6OnSaJDpK3sPaN7mJMhjN87o6DcTSCR
	 2Ml8NJ7aDTQs2HwKukz9EYIUWw9f8wqN/zkaXRygxd6ZajCSJknzvJzml6GtHCMfeoeTm
	 yYGwjnNHjT9cOEIA5tymIUHbi64OtodoKjBYvohqasp5KqdN1LsygVi5jT0cO1IXJK9dw
	 ZApntj5Ex+rLBmo2lliURCyhBbpBBZPbJMfuEhYnYUizqX0ty6wK2/YK5tQoawgiTL1fT
	 tejSupaYpLEkbdInvTMHoxTHokSA0lp9a9q3JH9+l69HsicGfJcGmbal04OLL4+1scA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
	b=MFGLXxRZJcYwhGV6h2o/GSClgqLMmCKuhwICtr3sMmX1JEl7m6aZH8aUn/kN3CX9AGMi
	 Xlfx2DtvM5Qrs91DxAxLpFVNV3/BWNZ7fsipunwqK9vbLCFTlRJv8JY890mg0nxRVJ8gY
	 PyB8f5qa2XJURXwfieZau+JtqYH78gxSuEuADVHmVUOXocVA5DofxmVAelmxM6qIlvjyx
	 6s10bEM7ODAR7nLG2yMCtHyoi4aa97U4yLzTBm/zoipRd7fZHsqCQ1R8P/Nvaydv5oaGg
	 llNEMiJUojybdXwhXd24URIeO6dGQ0JKqIQhQJ6nfbi52rYlbzL8pgQer5dSfZL5zxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdOg2MfC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A3F606A336
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 18:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdOg2MfC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so3245049f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 10:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668344; x=1797273144; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=OdOg2MfCUhb9HvAyRC4ftHkJVCu07WAETo8D0ges/KMC+cjYnAvIsLFOpOFYhuvg+o
         BFx15t0B145OYG0xtsoUgpXH70fnNjmG8PrW4ECovC24HuRQYwRoQrdVnRDP0il8eSSu
         EUfVt/5Ga7bFV2fklLkZNUbghgiIAkfp4L4ueiuZuoGL1/rxguFzNbJxeoVFPjnKiJoE
         S5oZGiRqs8CP2Ly1KPk9px/xtQU/H9tt+92uQhcQ3m9QJ3LJ5UD/iblUeIxbYGFdb0hY
         h3sBGB/IIrRUlJVh7cwlgy+DQooThekala8y0eX0f+QPgYjLfIxq3489DSXqozO/vy2Y
         thmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668344; x=1797273144;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=dWMuJARuRYeIMYc9MellhAAKmFlIpnFZcjKj0eqo6iWNk4QDEli+eVA57lxoDdy1iK
         gxM+TABNOXTcD5Ze0FnJwHm2pEwEcUNTCAOaJifu2ln/Sa8+EngbdS2mun6YXMz9CtMd
         Jz1tGvHDlZywvdZ8DBhhcj31cv8gvbnMzOEpUM9wPBg5b4A9TDg7CoOsp4+HtHcVRrvB
         5gyYBeOUZNEQoJMxG5oFegpwU6V7wO+8dmC2FHLZqg7QHmQD7ymyoErqwHz2aioeYY02
         OO5QMaoRGH9wz19hdEreG7NEDyEbAiV2RwXTm6QtCymnptTpzG0R1974L5at5ZkzR5aL
         yYRw==
X-Gm-Message-State: AB4q+uG5msmZWeTi3CamTKTAPc6v1dvFs9kjz9/mxaclhKtCliMN9Yfb
	QvdGWsRzqpOJ8amt7MjdsuIjSIsp+IKD81To0+VJVYi/4MZzDHKSEVAKjpXgvZ2g
X-Gm-Gg: AZFdTZe0WXpLNlPspqM3Cnfd5vHyQ+ll2BP5zb1TsH08Y5M5bsYsImlQheXxbPbEuxk
	A9v6djkumma2LeT7hc64p5UdPuHacqzzfy/76+EGWHAsGTbi61rizuCZlf1Rnd2ijQJ0MRoPyvk
	mzHhRqwG3jxuOkGqO9EeDuMwmcWQpNOnPR4s2n4wA6b5rV57ejTELA/GV/HFdfEsh56oSfILCE2
	/8kMQ1ovFAr2UhYt2EzQMuk3QA7PeLGQn0jDCxQ4yMdsVZfoXpDRv+NN8O+69ffS3OYlyJg2dlQ
	tLBGonuI0CCWoPCXaH9XNLRVJyPQ5/9IEYRc2buvTdvtcXP7RUgFIAW9Sy9BSDDzDppGrRTDnas
	uEeDdHrZEKMgWLeLUx1h1CUaknN/3/Jn5OUi99AQcyEO+lkYTBNVVyQiGlTG/e4rV5tTSNKB/Bj
	T180Gr2dGIUWdGbPKCPq79tIaSJuDwzwSkquTzG+qXtsBGXeXCU+iCvDYYveXmx+KKyEvMxBz8r
	cL/k4hadE45RrUIzPbATh4LAkQgAW5YB7XvYxXJYkvLnkIwvTTAqClxO1R8lW/frEn2LDQ9t1p+
	L9Cg54+mNfU/zODmmnCmPVsTBLaShmBxm08HQQa8PWdL4wyNI0sCCScBu+A1MUTX
X-Received: by 2002:a05:6000:4383:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4d1ea1d5cf7mr25445188f8f.28.1796668344211;
        Mon, 07 Dec 2026 10:32:24 -0800 (PST)
Received: from localhost ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm26237361f8f.11.2026.12.07.10.32.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:32:19 +0300
Message-Id: <DNEPRSWHLCWU.2ZNRSNEG5D8R4@gmail.com>
To: <sashiko-reviews@lists.linux.dev>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
Cc: <linux-clk@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>,
 <lee@kernel.org>
Subject: Re: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
 <sashiko-outbox-254715@kernel.org>
In-Reply-To: <sashiko-outbox-254715@kernel.org>

On Mon Dec 7, 2026 at 9:21 PM MSK, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: mediatek: missing mux->reparent update in
>   mtk_clk_mux_hwv_enable()
> --
>
> commit f9cd3297ea865f8079caf6d9ed2844922a5c4bd5
> Author: Alexander Letuchiy <asalde.le1@gmail.com>
>
> clk: mediatek: clk-mux: Add ops for HWV muxes without FENC
>
> This commit adds mtk_mux_gate_hwv_clr_set_upd_ops and helper macros for
> hardware-voted muxes without FENC status bits, polling the mux register's
> pdn bit after the hardware voter status bit on enable.
>
>> diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-m=
ux.c
>> index 5f4b07e7c757b..5e322af4c000e 100644
>> --- a/drivers/clk/mediatek/clk-mux.c
>> +++ b/drivers/clk/mediatek/clk-mux.c
>
> [ ... ]
>
>> @@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_h=
w *hw)
>>  	return ret;
>>  }
>> =20
>> +static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
>> +{
>> +	struct mtk_clk_mux *mux =3D to_mtk_clk_mux(hw);
>> +	u32 val;
>> +	int ret;
>> +
>> +	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
>> +		     BIT(mux->data->gate_shift));
>> +
>> +	ret =3D regmap_read_poll_timeout_atomic(mux->regmap_hwv,
>> +					      mux->data->hwv_sta_ofs, val,
>> +					      val & BIT(mux->data->gate_shift),
>> +					      0, MTK_WAIT_HWV_DONE_US);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return regmap_read_poll_timeout_atomic(mux->regmap,
>> +					       mux->data->mux_ofs, val,
>> +					       !(val & BIT(mux->data->gate_shift)),
>> +					       1, MTK_WAIT_PDN_DONE_US);
>> +}
>
> [Severity: Medium]
> Should mtk_clk_mux_hwv_enable() check mux->reparent and write the update =
bit
> to mux->data->upd_ofs after the pdn bit clears?
>
> mtk_mux_gate_hwv_clr_set_upd_ops uses mtk_clk_mux_set_parent_setclr_lock(=
),
> which sets mux->reparent =3D true when mux->data->upd_shift >=3D 0.  As n=
oted in
> 31a42c2f3b5d ("clk: mediatek: mux: Update parent at enable time"), a pare=
nt
> change made while the mux is gated may not take effect until enabled.
>
> If clk_set_parent() runs while disabled, the mux can stay on its old pare=
nt
> after enable while the clock framework reports the new one, and mux->repa=
rent
> remains true.  Checking mux->reparent and pulsing mux->data->upd_ofs unde=
r
> mux->lock after polling, as in mtk_clk_mux_enable_setclr(), would fix thi=
s.

The UPD write in mtk_clk_mux_set_parent_setclr_lock() already takes
effect while the mux is gated on MT6895. Tested on hardware: with
mdp1_sel gated, parent switched univpll_d4 -> mainpll_d4_d2, then
enabled through the HW voter; the frequency meter reads 273 MHz, i.e.
the new parent. Same result when switching from mainpll_d5_d2.

This matches the existing FENC and HWV+FENC mux ops
(mtk_clk_mux_fenc_enable_setclr(), mtk_clk_mux_hwv_fenc_enable()),
which don't re-pulse UPD on enable either. mux->reparent is only
consumed by mtk_clk_mux_enable_setclr(), which these ops don't use.
