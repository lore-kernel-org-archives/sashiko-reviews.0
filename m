Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922506;
	b=4l52vbje+9TITjJ1pvEgS/dO3VR7R6KPDH6xakKUKve+nbiWK/KFA1dHd8xG89bYoybd
	 n+98mAJ5yj05ubuoH/yLWTI6HnsIv/1xXi9t3bfNPTFzqs4KdzcEMhz+tlBks2a0pBo0A
	 n4HGWO++FKWsfSYAHOfqMU7uZx+UcebSiFnuFqZhmBoj4AVjk+f094jITH+8oOEvfrVF5
	 wvvhNNXJ0XY35jvD1D8Ofi3Rle0gKJAsTmAJGLM3H/I3bciXjZGLbOWU14+XTcm1SZq+t
	 cpNbPk6iBN12grsJtoDH51JKnphkh2SvOeNK/Ub6++SKMP8ksuRYrhYAe4m36RrcdPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
	b=IDPTbzwYDBCHoZbx2LItvKciyhu+i7D/s/MYu//eZvUqOc4A/mh+2d6rVnogUB2honwE
	 vhak6DCNnd9XBvenyvRKfTt/UU5QfZfwsk4i/SLHIzAORN4xgkY8yvb9/qbM6qD/qpeSh
	 M6jzR7hmKksHJUffDD4io2INopNmg4vjOpgM4bOigjPR4sPMcGzEP73tUnVIrRnUwx8di
	 au4DlQrPDjuvDoB6ldIGsZidKBNcGzuHjY1QgwanqdCc2W5OZJuYA+JzWXX9xX/AdlKMc
	 FsftL3UE+vgthv86gAo5Ktc8NxC+IxfjO61OsDjgnWg3J0VqkhJHgn4UuXwhqBn9WaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZzAxr8eB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHCgHHjP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3993606A682
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3993606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZzAxr8eB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHCgHHjP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VS6e1682460
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:55:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=; b=ZzAxr8eBDmKBb//3
	SHPeBfTQSkg7xlMGjt6WaPvMsDHDQ8+e+ZliDZpUEi/xNip5cLR3eKqzU0vucsJN
	LijIDTRmPHP0AM+p/o5DY+mRoXiJERIZqenA+znGFr0dN0o8FSqYftYLXtyaWZFW
	/x8egcnzK4AakYsnFjwLP/Erwp6nZEkFgE18IhZOTL9i4DQ4mCLs3FPRSLKqZbPp
	zMP/I+izAqI2sfbI+T5kmhrN1zE/1dIYuxx2qcp6ADAdQm0pSmmhZcWcggyxPBkQ
	160Fe9c407dvOCPrpvJk5AubgpI2Dy5LLLnA4VA4dNi81T5mUJcHzIZlTxsq6OdY
	CA9gqQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wykrsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:55:04 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b3b7d66416so6253287b3.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 22:55:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797922504; cv=none;
        d=google.com; s=arc-20260327;
        b=cPtuoZNEyUt68O/fRJxfK0VBQQQGnQbReumaevwaH7zmNXsvTVYUfzgBJuYU4Lgl64
         QrHilPAw3W7O/qzJjLrhGTvTP3LQ6hTunXfeZrpAwfNXA0vr9VHsYrBCCJ/UZUHT7Jur
         5CCyglC9LQNxaJdJYB2yVuSDbtHToUkSnfr5/dhCBGUF3D4N0ktrlXsqSdT7OUtt4HSP
         KAQ7wYNKtEgYt6UP3fSs5DYKWKgHu4qNXqfPXTW4aCRi2fy4eaNAWJSAzL7ueK7S6NnI
         g4Bg01gKu5VqNjnPSHMn24dtCF/NpTUOVaH9CKa65dWWzzKFkwH0I5qnPQzDjmeNM7Be
         j51Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=D2iEh2nc6169/tNpKjXWYpQrXCwQkIYrAeMyXeFJQVr6WyCFG8RNf4EV32aVCn0qDX
         UJbRyozr8BUnU/MFcuULhVXyYe1/sAkJbbMAV1FoHlgbNT29a4RRZr5AJ/pPaoU713aF
         tf5LjbQRemmjIUDtbWv9KShRIZUwn83piarEEUnvQQDy6uLsDW84ZQeO8zqgv6SMaBm+
         jcAWmBCFErzG3XL5m3KyHMS4XoH0u4UqJbJ/++4hyCkcxYVSzEXdlss6q/UBwuwzqPET
         /kFXzFFC06sYa5j/3Q7/vnvfHvgv5TYpfCEcM7snazqoOv1Fb/pWM6udRkjHh2jHg3Vr
         hDrA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922504; x=1798527304; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        b=NHCgHHjPxRM+XExTYH4lgz+08EjdE6jgHPb44NBitKFMs5BhR8f5kj5PKYWjV6rIiI
         zB07p5hiruz9snZSVI5qRdxNICuB4m9qdlouBxvzIi1NapBXlzWouN85fPvBGY3coSsI
         ZTMUJQn6CIWH2JV0RT6OlUULNqs8SsjoWTTJH6F1Y+e5J6GcHvb8jq+vzHH1fE6VT4G6
         sQhh8qYNQdnsQQeSCargyYifKQi3/0DDSkBWwDc/Aha3ddtE9A0kekPrgzCUeUlNmjob
         6kBRtnVuwTRn7FJ+bDBdxa+9tOkoE0nNOYmLPLipFtGeKLsD6IItAkbt1S6mNth1n2Dg
         wLuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922504; x=1798527304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        b=ZSKHKKvA66HORcTm5ReuQ5uiCNIaFtCuvMnBNNPEBl0ixKgvaIknkPHzKUGyWeQD/L
         yB8+sVzLM7rX01dhq3Rw3gb2CIj/K2B+Z+e61FLaFN9LpVRtI+BTorgNKuflG+JXmcE3
         IdKCgr74J34yPUfn7wIrcFa+Mk+k3UxDHxp99eVj0+X3urkrIw5yN74i8nmi20Zm2FLi
         qsorAOLrExHJKx/mqdeBWkVSiF1iKUPfodQzIFNF/FTvyIbk8Vd/F6RZYJIMvFs9Uni4
         VhGa/RUc9drhWt4FULF+Qm2Q4X1bX6bASDWK7L5bLYT/GB4s7UEbCR8O+JDW9hAIWsPc
         774g==
X-Gm-Message-State: AB4q+uHqvh2F7xulya1z0HLlBZuO72mQOD6oJaSlX08F8WUk9JVIXQ78
	qFR4+KoWi784S4wzAC8WSwUqqJn8PyhVMLYasI2X+yJ4mIFJXIlvkKQ5YNLHZotX6lrWqKze8fi
	cBoidXpgQxATvMTf9Rt4cgzI6ydTaAvFEvh3J+DWCQu8hNhmmSkdhVpP3cuxrB/h2ekTvrasL3u
	zK7pN6ZQhgiANRzGoUANuZJK7FJlP1RlB7+ecD1v8uHcsuTgiQPv3sr88x
X-Gm-Gg: AZFdTZcFx0OOHd57kZolkh5ew3Np7I8eLhcqY5A2iuPCuwp2ZZ6TrBsfAgD0x6QSeTr
	as/b86pq5/SLOBXxuzbbHPMaICctvLveu4lOGJUH2sw5CJTVlI5tmQOfl8n/jgYwZSW8cpBu5yk
	L9YU2ACGq1WCq96rBJYVOu0myLu9tjepUkCpdOkYqsdjo1x/BuLuj2YWN0W1ACSQEhuK2/
X-Received: by 2002:a05:690e:d4e:b0:681:e141:b0ec with SMTP id 956f58d0204a3-6820ebde08fmr226810d50.117.1797922504282;
        Mon, 21 Dec 2026 22:55:04 -0800 (PST)
X-Received: by 2002:a05:690e:d4e:b0:681:e141:b0ec with SMTP id
 956f58d0204a3-6820ebde08fmr226805d50.117.1797922503901; Mon, 21 Dec 2026
 22:55:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com> <sashiko-outbox-281181@kernel.org>
In-Reply-To: <sashiko-outbox-281181@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:54:52 +0800
X-Gm-Features: Aa3M54rTKjLhJtW48i_e7SpHxN2drxdEjbZaYbxCnRDgQB5appP0wUmqMAL1rm8
Message-ID: <CALEwO=kimfViW9AJ4RmsnYm2gwrhmSiUw8VLNgLhtX0U06iSnQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXyiX4v7BHlhPX
 SckBtHMdT30tQ26VRj2WgH7tSLC2c6onT/ciPXl5Gd29S0necl2M7eDYBljH/ep7eL80LpEXv+Q
 KYPMBbZ1FbYrzajt3s09DXdciiU5jPo=
X-Proofpoint-GUID: G-RTdcFawBHzNGJtRkIwoJge0vU-0Yav
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2a1ec8 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=vVg8k97m062owegCYpIA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX+ytFjnaqWnia
 wvznDW9QQP8JovAbfPOMp3cQI8iY+cW2mY+iBAAoNjROTfPw0mdR34JnnbupRBJEg/M+AhERjpU
 AALV6SYXQbUT8Z1cIhKHwSeAVSUryUDyqRWMUAxqqmds2I7TdIIM7r5c6RBY9nOmlrH919QGMoV
 6CC8rdLOB8ap7kRtVn4+uqqp62JYkDoarJbLtMUt50TkpHQX31QjyXRO1UMNVe3QfKss4nAixX7
 iEyz27eBH8tGOx7qy9P8TrYlohtcV0uB/wg/FVWKaGbwOuN56cxkdT4n35lhOjicRtm9wrdXliG
 C5Ir/2r+QNxQ9vmafDGXqEC3utwU29vMl0E0KWjBblZR09p5CTpwkFVQ4/5M/OwvE6XHQzxEbOD
 ktZ1AMeyiDl7FhSliQwHITXAVtFeVuB8B5XQlV5FaNSrpT4uilq35kkeY0QjlttPxa4bax2lOWF
 maILJoY/h8r4WPTuHrQ==
X-Proofpoint-ORIG-GUID: G-RTdcFawBHzNGJtRkIwoJge0vU-0Yav
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On Mon, Dec 21, 2026 at 4:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom: synthetic incomplete dev_pm_domain_list in probe()
> --
>
> commit 2022cad2d3f7af278b89e058d4c534bdce31fdfd
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
>
> This commit replaces the OPP API in the Qualcomm SCMI SGMII PHY driver
> with genpd performance states and adds power_on/power_off callbacks so
> the driver can support SoCs with multiple performance domains.
>
> > diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/p=
hy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > index 81bed5702bc17..bd4ed0f896c61 100644
> > --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
> > +     if (cfg->num_pds =3D=3D 1) {
> > +             /*
> > +              * The device core has already attached the single perfor=
mance
> > +              * domain before probe. Wrap it so the rest of the driver=
 can
> > +              * always address the active domain through pds->pd_devs[=
].
> > +              */
> > +             if (!dev->pm_domain)
> > +                     return dev_err_probe(dev, -ENODEV,
> > +                                          "no performance domain attac=
hed\n");
> > +
> > +             priv->pds =3D devm_kzalloc(dev, sizeof(*priv->pds), GFP_K=
ERNEL);
> > +             if (!priv->pds)
> > +                     return -ENOMEM;
> > +
> > +             priv->pds->pd_devs =3D devm_kcalloc(dev, 1, sizeof(*priv-=
>pds->pd_devs),
> > +                                               GFP_KERNEL);
> > +             if (!priv->pds->pd_devs)
> > +                     return -ENOMEM;
> >
> > -     ret =3D devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_d=
rop_level, dev);
> > +             priv->pds->pd_devs[0] =3D dev;
> > +             priv->pds->num_pds =3D 1;
> > +     } else {
>
> [Severity: Low]
> Should the driver be manually allocating and populating a partial
> struct dev_pm_domain_list here?
>
> struct dev_pm_domain_list is owned by the PM-domain core, which builds it
> in dev_pm_domain_attach_list() and expects valid opp_tokens and pd_links
> in dev_pm_domain_detach_list().  The single-domain path leaves both NULL
> and adds two extra devm allocations solely to index pd_devs[0].
>
> Outside probe(), the driver never reads num_pds, pd_links, or opp_tokens.
> Using priv->pds ? priv->pds->pd_devs[priv->active_pd_idx] : dev (or
> storing a struct device **pd_devs pointer in priv) avoids both
> allocations and leaves struct dev_pm_domain_list to the PM core.
>

Agreed, there's no need to build a dev_pm_domain_list for the single
domain. I'll drop both allocations in v3. The device is needed in
power_on(), power_off() and apply_state(), so I'll put your expression
in a small helper instead of repeating it in each of them.

Best Regards,
Jichao Zhu
