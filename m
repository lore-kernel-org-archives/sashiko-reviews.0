Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562593;
	b=ze1QrzSocBcvHdnpha2whoog+Qm4u/9ess7bf/HFKgKS2bY80NThwM96D/5zPJEr6+Xg
	 Hkx+feOEWecPaTp8HKBdJ/3LdWeaC26+fP76R0NoVdQmsFlmpQLQoxdir67ADdgqClB3B
	 BHEsEYUTqEwYr9NWDQUuJhAFgszrrVxFRYADBtXy/xlZCBI4wQfZ5vb7HtayqNGLdBK3t
	 4HsgyLip7DFN1F6lCDG3uTlYNIryFVVwY6RAD83AXkS/o5dMuIzN/zZo+GSl91UqVJ5D7
	 hG2vboN5CBBDnedZ56b3l8NEZHpUlchcnHAgpvMsXwLptphzuZj1+3e4vo0OPBno7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
	b=vBcp/jxFTZ3vZqQG41lNI7jMEyEK57NRI4B4ned+gFYnnrDiOe1FEwXvCdJRoSc+Eogx
	 tBvqz1OgAxZjimMuLnprmJV+RqBujkqI2RWNAFpd/jnbD5lYwwV4Iwiq7BFBxeOau75wQ
	 0iCScGJYyYc0A79AmOStzlOI8uRC3/9RzkU98eQ/svME48NN4y0Uz20YvaEW5bNmg1hxo
	 fnNe4Q+JW0YeDPAIzbBu/sKTv3qGc1HxYsLppm0LaFYL4uA7Tkc1Hl4BHpFsoGRO3d+oJ
	 3DGnTNehXC64+uhISof12Zs/QLc+myfSHUk4pq+NhSPxiT0aDSYyqlZJ2jKJXDxUphg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4dcb9s6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CFB606A687
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 16:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CFB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4dcb9s6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so43567315e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 08:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562592; x=1799167392; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
        b=x4dcb9s6vZIM+tVbtADBceOYDBzPO+h4hvHdlNE6//wbh6hgrZ1v7mVINISvnSN1ZF
         e154naNYoBHqpTdvjiOFuB/npkfQEmUCINQWX8rq0wTTrgzQoLoBYNO/fspiGhKyY1rs
         ekqOIESobBK7In6TBJfbuFGAV02gub660+bHADFrn2WKEFWHZqV+T9WWXRy2N0X1vWMe
         H5SLnwb80N1dRi/7RCch2KlHZ1rdyTyuSHIdJQSUp+wV8+/PmSCSlRhxhIdKnfMFqjPO
         gKHDw09eVzs3k+BBSLgBMnxuvJo5yvSUbFhsUeR/YCXwNBxx361JgpoEJlHzMtOpLz3X
         alIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562592; x=1799167392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
        b=2RA7MVYiuFhHPV2KgObdsnzGgwyeBGhUQfER1ICIQ8yKzo/BkHAMk+EbTmb1+rifM+
         5XD8e9hceRISjDR5i90e372z/nOCkSnagyaFZKZTmUEQ1XYdlhbjXEOQnqngsREZtbZE
         RuRyx0Yyl9GwwntiNzUTx8RW14/NqPhCk5ODShlUDaRNDqZcXYkZlMfVUy7f5cjONfgR
         lWBLUdOd+EsboIk1vBlYEz43+iFeYwC84C+PG6j/lLMxrkQ9dCajuljiBbp9n+/qojCc
         u6pxEC+uFaAyMqMfPddU24rNkZYV5LoUYpK5EEDFNHjctSGbh30ecQ42QhfHkAuzAEL/
         rHTQ==
X-Gm-Message-State: AB4q+uHgr+Ay4W/zTDfgCn71IomPAYoK+VizAUIlyOhsutKIPiEhSFp9
	pVY6Yhc+6BoifenBg95RbM8FAmhHj26QgDuYwQnhFV3Hg8yWngap6oH36gVRerMl
X-Gm-Gg: AZFdTZdxGR3ywBDZTaIdIn1U4RA0rLrcEeCfXoKpRE2ObWceiRilXS2GdSy4LypiEec
	7iFj0Ct0t218PBQVxBwmBzbhzgjVSN10gqgHrB8O/KyJVgAMNc04BAqAvgYfKQZVWD+32sfTs07
	pxkRGKfIXTL0W/hbspD01DU46SqluoQd63KnqR4/WDYZ4lY7BMSbpYWZMUcVYT1GqXZNre2Nr98
	aiU9oP1LRQVZzl/2InOIOCY81/9xD+rrnfPB8d/Laj/H8rsGZdDhCEcwWArsGJYk1CvTSv8VPM0
	AzScvjcUak80tQgpyxpWVFlyky+sxdqkmui3EoUgCaMiKSbWZfXOvjwhnFrb8jivoTn48e8gkev
	cTk7blki7/DleDVQvP0HCfCPt9+9sXueQV/KB7rokOuQf2zCyARqkltdHkhXM3jAF/wAx+UuhJO
	Q14Y9ZWhCdly35TqWIfQ/ijmUne8gJ9J4ZRaYAcO6qtUgA9+YCUjt2UZ4ChFE2gb4cI1Uq56yjZ
	bntU62BElDl/h2PrbSXlmNgVw/qREBR4Xe9CRp4OujqVpJhKxyWhQ0Enl2JLd93AZyWUfQ12eBE
	pnDrwI9z4Rn7R/ScdBx7J995EJe9cVGMpFweOVjsISBANAI=
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr377629805e9.22.1798562591616;
        Tue, 29 Dec 2026 08:43:11 -0800 (PST)
Received: from owl5 ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm852183615e9.13.2026.12.29.08.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:43:11 -0800 (PST)
Date: Tue, 29 Dec 2026 17:43:09 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com
Subject: Re: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
Message-ID: <azPjHXTFUF-SqCct@owl5>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
 <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
 <sashiko-outbox-291740@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291740@kernel.org>

On Tue, Dec 29, 2026 at 03:38:15PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ASoC: mediatek: late num_links truncation skips SOF link
>   cleanup
> - [Medium] ASoC: mediatek: static card num_links not restored on unbind
> --
> 
> commit 15280a826d32da357508bbf8f37332631e506967
> Author: Gary Bisson <bisson.gary@gmail.com>
> 
> ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP
> 
> This commit sets card->num_links to DAI_LINK_REGULAR_NUM in
> mt8188_mt6359_soc_card_probe() when soc_card_data->sof_priv is NULL,
> omitting the AFE_SOF_* DAI links when no ADSP is configured.
> 
> > diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > index f07aeb6371083..0406e3bcaa407 100644
> > --- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > +++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > @@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
> >  	if (legacy)
> >  		return -EINVAL;
> >  
> > +	if (!soc_card_data->sof_priv)
> > +		card->num_links = DAI_LINK_REGULAR_NUM;
> > +
> >  	for_each_card_prelinks(card, i, dai_link) {
> >  		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
> >  			if (dai_link->num_codecs &&
> 
> [Severity: Medium]
> Is truncating card->num_links inside mt8188_mt6359_soc_card_probe() too
> late?
> 
> mtk_soundcard_common_probe() runs the platforms->of_node loop and
> parse_dai_link_info(card) across all links before calling
> pdata->soc_probe().  Without adsp_node, it writes platform_node into the
> static AFE_SOF_* links and acquires any codec references parsed on them.
> 
> After card->num_links is shortened to DAI_LINK_REGULAR_NUM,
> clean_card_reference() skips the AFE_SOF_* entries on error or unbind,
> leaking those codec references and leaving dangling codecs pointers.
> The SOF links should be excluded before those loops run.
> 
> [Severity: Medium]
> Does mutating card->num_links here leave static mt8188_mt6359_soc_card
> permanently truncated across unbind and rebind?
> 
> mtk_soundcard_common_probe() saves orig_num_links, but only restores it on
> probe failure under err_restore_dais and not on unbind.  A later rebind
> with mediatek,adsp present (for example via a DT overlay) then loses the
> AFE_SOF_* links and fails with -EINVAL in mtk_sof_dailink_parse_of().
> 
> Registering a devm action to restore orig_num_links on unbind, similar to
> mtk_soundcard_restore_name(), would keep the static card intact.

That's fair, in order to properly remove the adsp links it would require
to change the common code in mtk-soundcard-driver.c.

As it becomes a larger patch, I'll drop this fix from the series in my
v2 in favor of enabling the adsp in the device tree. But that means that
the adsp isn't really optional afterall.

Regards,
Gary
