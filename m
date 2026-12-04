Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406308;
	b=fQm1LzdwE4hUpzUCDLfIUf3QxkDWlNfBGHMJfOYq/otAkaKUNpjtGpk3eNMmgEhV3Zmv
	 3Sy6HCzX7qhCZ5z/Gt71nycXO1zAHvkaaHVzn407/6RxS3SsL/DP2rfAl+Rjv8WqfWN0I
	 yiljpKm53H9PM/QbxaHAqDRW+PbTRi3nNxH5zEcF/erC+57Utcdc/CgN9PAKVtUygD+Fo
	 GVU+UKdUZ7UaY1qJYgmZOadFGtJxUQtIOGYfmbyKxjmpZ64goiW11CY5qL3JDAuaRwCgI
	 IkuM52MSAcLnChGtOPZ/DnpmeAkEONNa5wuDfauN+0femddMO7UE7D0E3rgme94AtPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iG+6ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=;
	b=UK5xCx0/msYRBijbDZ66rHiN8VIgTkoSBIKpWOEylkZAz2FbacUCTr+H++xdNi4o/5sP
	 AtEcW52X3duaXyXn8xtJ3jXiaqt6giNgZKGsd0VQDWfJSRwTKvdX4rgnube6VHcO8xu99
	 aOD2imJOPjCafDiQURvqPDnkmziaRd6rWOt4rGR1g45/HDwTtQrqBGQ5NaIlDZ1pnMYid
	 2AuiHsaU1RCs2+STI5Cp719eWFzv1U+SxbsP6iQLqp4yicGUsbiHs4Zjk+LMuNplOkCP5
	 CW7zQ1pkIsdNkCugZwrkoH/Zm7l1M5pE08J6z2lrz4aazPTfJbIr3tFMsL7UMF0y1Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.columbia.edu;
	spf=pass smtp.mailfrom=columbia.edu;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=PErpIxbI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
Received: from mx0a-00364e01.pphosted.com (mx0a-00364e01.pphosted.com [148.163.135.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8767F606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 17:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8767F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.columbia.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=columbia.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=PErpIxbI
Received: from pps.filterd (m0499199.ppops.net [127.0.0.1])
	by mx0a-00364e01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4HgB5N1574243
	for <sashiko-reviews@lists.linux.dev>; Fri, 4 Dec 2026 12:45:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=columbia.edu; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps01; bh=iG+6
	ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=; b=PErpIxbIad7TTQmYLoAS
	dua/lxUvY1SR5MPRRg/svvdEYLmv8YOHged4KRTujtpR5GR0Rq9gwbvGRe5XuCRH
	LQxLJhRks44WYXetcebeKAkoSn/XkeqITQRfsCqd8iSuf6N+i6Ih9aSbp4wgTYG9
	WbKX5VWSWA4JG60tGAe1p16GM/mpjm/dzfQLTxdQr8AWc85AGyP1aT9TaweGz7we
	uHVjADMPC7oDXVfaBh68YeE+UHiwGnX2QBqBe1ZZlnH/brvI7A6odggRF4U6RP40
	Q4lHNW/1p6oY8cwA5k+6mDyEPdW/jPlzgc2WFkvWbBtWFJuiHG9P694Bqb71KMKz
	ng==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-00364e01.pphosted.com (PPS) with ESMTPS id 4jbq9940ur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 12:45:00 -0500 (EST)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b155f4eb8eso14089847b3.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 09:45:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406300; cv=none;
        d=google.com; s=arc-20260327;
        b=VfmVRMCLkQMVKkeYiwa3MJp12kpUd3sPtm9aIxueVaA+m+6KpZJZuEMSLcF/LYMHVB
         +rDkAN6vWkKDXgRiWMxCUg9Xmu+1EPQDzq1UebyYGcuPBNos28vIUU8WHtPMOFNrYI5i
         KtKjipaHNCNndGzlprmZnO0aQR6hokxIHBu05EK+zQ0wWLiEYiw/1J+AQOKW5khBON0y
         2E+6R9WE6kHLH6R0+xNhLkASCa9d7DzFC2g7l3DbXIk3VwrJDscvb93K55vdK39kubCS
         yEosd4Emql4OzwTqJD3P/DPF76jPBHFtuCGTvzJxUqRKwWqWdqzQ8Timvr4rtgrrkpn9
         Kpaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=iG+6ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=;
        fh=HhTV4G5+xnJ3thQDc6cpcOYMN3AitX7qB0zPfKB89LY=;
        b=LMh8GzAa57aSid66UsuRyVTbRawX4UPkTRk/8jV2kzJMxJHtM558HiwhNqJ6C0HYXu
         cKNDTWJPQEYMcr6a0eKfs0FG/lOHyIzTWia3HSVwRA93KqCGXfRYl0GBqE2kwrLecQji
         U+yG94WnDtDoN82cZ9SNXzpQ6KCFv+rvSlbgKluoZLrmtcvZ3p+k5Ar0G96JaBQTQLvn
         CGQ43zIZxaN3Q06W+tpYT7PUni6aGZfvGSW7FlnrDT/mHvj1uU4Ai5Q2G5/idx7eMf37
         MgjOT8WnGVyFd66a9drcgjJayJrWq9JO+D7onfnb9zheRToolmGyQccQ/l8bEzpu2aia
         hi9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406300; x=1797011100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iG+6ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=;
        b=cIjPrUVtDW3uGl2vnpo4E11ESjGdCYoTATZ1g0pQY+5Tz0zG8VqWU8mLUxulcPK4a8
         4qIzdv2vjSpgnM6C2ss3nyTSaEhWyYIv1W0QRIAB5AIAmUpNMZEkRzCyGimPkTWd5beG
         HsilO0n6hnac35LhiWoS0JcE71Ui48pX6k5kRplkZzfjivgcmgcYLpX7QpclAPIWbZii
         malmWLoqAvRWPMlxJu5SRX4/sc3cDxLDWx2HIrcE1osyFTwQOIUx8zJwG9gpd4JKvNVf
         /ZJ73Bgmctwu6Qc5sydD92Hj8dnp/2fnLBtdi8xHNlpUrYS0hZijZXeNToyDVihy4IPk
         JFFQ==
X-Gm-Message-State: AB4q+uGQK3osuMQcvYAWpr+odPA5Re/auGsoAUv1jAjSO0X7mqXEdLYg
	56ivlVgr7Gp3MbAZyn8fxfmfNre4nH535+yGNkvhKEqYMPoB6duSBbxvQSnPazSInz3kwB4AoYs
	sAm36v6WswvjPk7R2HvpnEwrEk6sld18Bvc979ee0x7Gect89ZbnBd6nA7dVc3oBXqhhalD9Hzt
	vrZGxXmut4wNRB4PS874Sn3oPwmDNmViHPZfNKEdZxJ63ckS/LmrM=
X-Gm-Gg: AZFdTZfx/JH+6KJly21M7z2dYoxqn7q6kFokDNLS/VFglZwJcv6DFD/QLmdOvXG0Jn2
	DTP8rya6Y6z/m6Yad4ToZCPkBK5q5NkVK73sQNmRfHXrovIH6QqeKsOKOJ4a2RecCS7ik87EVeK
	672UJ74yGn7UYX+MTcDJYPZf4PX7hi/oelkQBelo0IGeA3stwQH07ieh/+5Q04zqq6qpJvQtsP0
	XVUznkC4oRMO2wWm5Smt7uwuMKlP8MfhlfhQFC42NSHZT3qL2NEpm0ZEAsuMBoKyqYqO2KGLtQy
	LtTGKowa3A0uRG7YysQa2NlJ4rionB5c+w==
X-Received: by 2002:a05:690c:601:b0:8b4:cd57:6e72 with SMTP id 00721157ae682-8b66063ae00mr11158547b3.11.1796406299784;
        Fri, 04 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:690c:601:b0:8b4:cd57:6e72 with SMTP id
 00721157ae682-8b66063ae00mr11158507b3.11.1796406299403; Fri, 04 Dec 2026
 09:44:59 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-vgic-v3-active-priority-v1-1-9ce5187224ce@cs.columbia.edu>
 <sashiko-outbox-250322@kernel.org>
In-Reply-To: <sashiko-outbox-250322@kernel.org>
From: Xuheng Li <xuheng@cs.columbia.edu>
Date: Fri, 4 Dec 2026 12:44:48 -0500
X-Gm-Features: Aa3M54pEWb5M--DGC1nesCkKPFIsxVjWLMQb6oKRCBDBF-LPcRcH1RF76z-e9jI
Message-ID: <CAPOPQMA9jvAfmh1Z1AJX=_=fJ0eSB=zB6UDco7geoVFx1uJqYw@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: vgic-v3: Use the minimal BPR for the emulated
 active priority
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
        Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX/18QCwuKolqM
 XZOzo5NbR14X75gsfaS8j7w9kS+ybv5Q23GRugDene0BzVrTR53B/MNdpaDjTP+rYSnEtA/LcW1
 cPksh+HTX5G/gANVaegJx2I8vLa3u/TjYw+Gh+zERxdy8H0Bnu4O3X16oIfMN+O/qnUmPryliuM
 pwyubrqLPixam3gm1IWqNL38XgqmzL3tGtVGRgR2wLkZaQDn2rc+EO043nEi7BABl9OM+amZ6nC
 sJnhphzFrxZUOvpVvfGjFmNLZZ6FKHODqjgyq69Z5hnKevjAztigWkkJC1zDi2G01V+b5HioEzc
 TgxKsETo1iFK5vv4qRXSqFZq06wx2QXa4x+Hmp5yQVevPaJcYdo2Ul9F+f+5sktRAngJ+U54JUG
 F99NMoYTgzwgth28ZxYSY4b1rYTUZDTRwMRblF2sgjYF/AwEYUUB6zpyRrik1Vf6T6hI+eyEHxf
 bFlmwzz5Zr+uM8XgnJg==
X-Proofpoint-ORIG-GUID: RU65Z8FM5HFOixjWLLQVuwXO2SI1KSmI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX30UZ70+/59S1
 hZF7AqSakSRA0rlk/+0fikEheogaT1V27jJbzPQfO2xNMiUeB4TF/ooXROa4mpbigAgMRlO0ldt
 8h9LDKsvN6Ygo3z5juZCt2e5ujOrjWsv1pdArxSXbNU9m2rVcXJ2
X-Proofpoint-GUID: RU65Z8FM5HFOixjWLLQVuwXO2SI1KSmI
X-Authority-Analysis: v=2.4 cv=T5gZ3PKQ c=1 sm=1 tr=0 ts=6b12fc1c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Da8U98TiO7q1upZEImrf:22 a=G--0XuH5328wxK7v7Suf:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=tcd1rHyHMJY0m_2xGo0A:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11986
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 malwarescore=0 clxscore=1011 impostorscore=10
 lowpriorityscore=10 adultscore=0 bulkscore=10 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040070

Both points are right: this version only changes the recorded active
priority, and leaves __vgic_v3_write_eoir() and the preemption check in
__vgic_v3_read_iar() on the old BPR-masked comparison. Please disregard
it; I'll follow up with a v2 that fixes both.

--
Xuheng Li

--
Xuheng Li


On Fri, Dec 4, 2026 at 12:32=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential issu=
es to consider: - [High] KVM: arm64: asymmetric BPR masking in __vgic_v3_re=
ad_iar() preemption check - [High] KVM: arm64: BPR mask mismatch in __vgic_=
v3_write_eoir() skips
> ZjQcmQRYFpfptBannerStart
> This Message Is From an External Sender
> This message came from outside your organization.
>
> ZjQcmQRYFpfptBannerEnd
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] KVM: arm64: asymmetric BPR masking in __vgic_v3_read_iar()
>   preemption check
> - [High] KVM: arm64: BPR mask mismatch in __vgic_v3_write_eoir() skips
>   LR deactivation
> --
>
> commit 4db6cbe64dc25717be9406f747d530f50d9a2d05
> Author: Xuheng Li <xuheng@cs.columbia.edu>
>
> KVM: arm64: vgic-v3: Use the minimal BPR for the emulated active priority
>
> This commit stops masking the interrupt priority with the guest's current
> BPR in __vgic_v3_set_active_priority(), normalizing the priority directly
> with __vgic_v3_bpr_min() before recording it in ICH_AP{0,1}R<n>_EL2.
>
> > diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-=
v3-sr.c
> > index 2dfb5ff9db575..ef8f003cd52f9 100644
> > --- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > +++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > @@ -669,14 +669,13 @@ static u8 __vgic_v3_pri_to_pre(u8 pri, u32 vmcr, =
int grp)
> >   * matter what the guest does with its BPR, we can always set/get the
> >   * same value of a priority.
> >   */
> > -static void __vgic_v3_set_active_priority(u8 pri, u32 vmcr, int grp)
> > +static void __vgic_v3_set_active_priority(u8 pri, int grp)
> >  {
> > - u8 pre, ap;
> > + u8 ap;
> >   u32 val;
> >   int apr;
> >
> > - pre =3D __vgic_v3_pri_to_pre(pri, vmcr, grp);
> > - ap =3D pre >> __vgic_v3_bpr_min();
> > + ap =3D pri >> __vgic_v3_bpr_min();
> >   apr =3D ap / 32;
>
> [Severity: High]
> Does removing __vgic_v3_pri_to_pre() here break interrupt deactivation in
> __vgic_v3_write_eoir()?
>
> arch/arm64/kvm/hyp/vgic-v3-sr.c:__vgic_v3_write_eoir() {
> ...
> act_prio =3D __vgic_v3_clear_highest_active_priority();
> ...
> if (grp !=3D !!(lr_val & ICH_LR_GROUP) ||
>    __vgic_v3_pri_to_pre(lr_prio, vmcr, grp) !=3D act_prio)
> return;
>
> /* Let's now perform the deactivation */
> __vgic_v3_clear_active_lr(lr, lr_val);
> }
>
> __vgic_v3_clear_highest_active_priority() now returns act_prio
> normalized only to __vgic_v3_bpr_min().  With ICC_BPR1_EL1 =3D=3D 7 and
> priority 0x78, act_prio is 0x78 while __vgic_v3_pri_to_pre() yields
> 0x00, so __vgic_v3_write_eoir() returns early before clearing the LR.
>
> For EOImode =3D=3D 0 interrupts and LPIs in List Registers, this leaves
> ICH_LR_ACTIVE_BIT set (and skips gic_write_dir() for ICH_LR_HW
> interrupts), wedging the interrupt active even though the APR bit was
> already cleared.
>
> [ ... ]
>
> > @@ -752,7 +751,7 @@ static void __vgic_v3_read_iar(struct kvm_vcpu *vcp=
u, u32 vmcr, int rt)
> >   lr_val &=3D ~ICH_LR_STATE;
> >   lr_val |=3D ICH_LR_ACTIVE_BIT;
> >   __gic_v3_set_lr(lr_val, lr);
> > - __vgic_v3_set_active_priority(lr_prio, vmcr, grp);
> > + __vgic_v3_set_active_priority(lr_prio, grp);
> >   vcpu_set_reg(vcpu, rt, lr_val & ICH_LR_VIRTUAL_ID_MASK);
> >   return;
>
> [Severity: High]
> Can this asymmetric BPR masking in __vgic_v3_read_iar() let lower- or
> equal-priority interrupts preempt an active interrupt?
>
> arch/arm64/kvm/hyp/vgic-v3-sr.c:__vgic_v3_read_iar() {
> ...
> if (__vgic_v3_get_highest_active_priority() <=3D __vgic_v3_pri_to_pre(lr_=
prio, vmcr, grp))
> goto spurious;
> ...
> }
>
> __vgic_v3_get_highest_active_priority() now keeps bits below the
> current BPR while the right-hand side masks them off.  With 5
> preemption bits and ICC_BPR1_EL1 =3D=3D 7, an active interrupt at 0x40
> is preempted by a lower-priority one at 0x78 (masked to 0x00).
>
> That sets a second APR bit so the preempting interrupt's EOI clears the
> higher-priority interrupt's bit instead (and equal-priority preemption
> aliases the same APR bit).  Masking the active priority with the current
> BPR as well needs to preserve GICv3_IDLE_PRIORITY (0xff).
>
> --
> Sashiko AI review =C2=B7 https://urldefense.com/v3/__https://sashiko.dev/=
*/patchset/20261204-vgic-v3-active-priority-v1-1-9ce5187224ce@cs.columbia.e=
du?part=3D1__;Iw!!BDUfV1Et5lrpZQ!Uk84SO-dcQK0c5Iex2KyHDghOFA4jfO1blQQsZ9OXF=
6dFIocnfNtHjyHJGCxw-dPbzApoSuwy6m8E0NhM38J7cHHb6Q$
