Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349334;
	b=ovPUG+d5z340asednBEPk7279+DfdFBxeXWU5NTxNsvst/bZz9DLH3fUzlkjh2MR6vpN
	 gd6vNDLlLHaRuT0WnkdiHS+ufrhHHmo5N2XYxSj4ipOJpFkuy9Z9/BSo7ZV9SuV7ILXos
	 jT9kW1Fx9PI697Z/vlATG8xJNhtu/UzLhYG5/AAcIjDSvTTQLDDzzhxUG+M/heUFXOvbo
	 Iva2P0Xvu1NcmBwR+StVIQU1EgaAasGuM7ymU5fuKpZJo1SSTQAMPtB1AQQCsukT19Box
	 GSgPHPm2p8b8ds3W160MdbuWeCsYBnjy6AsxPS1eI/x+Izho8s4kfFXjsbioLD/r+EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
	b=B/IjqTlchKR2lugqQiJ2c3p8460dedbKvBskIsTzdYhuMtRYBLzCG9P8Sv6XGwYp+e7N
	 Rk86Mtmg/8ZNuCzQQCQFiCGYVvbadz2cP29oGuMPyWG7CD1LvxinvNFlndna6OunVcCvy
	 osOCgQOmwKodV1bCg9LGygPAiXtfr7UfegZx+QWN7LvYddBr+jS+Xg2Ygh41sWkLn5GG8
	 jBVzF9pHQxYDaCAHZ2GT9YV9ePUjZyMJwAWJAE0IRGOva979N4hXzcwgOYCx7jKImicHY
	 sw8WDYmtmnPXicMf1IzB8MQCPTcjeQOJZgrq7uLud4JSQFcGba2hp8WEJSXdeXITM3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=Bilodbly;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=aU6nvKk+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.77
Received: from mx0a-00206402.pphosted.com (mx0a-00206402.pphosted.com [148.163.148.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91ED4606A322
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91ED4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=Bilodbly;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=google header.b=aU6nvKk+
Received: from pps.filterd (m0354652.ppops.net [127.0.0.1])
	by mx0a-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCrnJ61533424
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=; b=Bilo
	dblyYinpoF+VA6QdFfIhZcel37dV4NbgboSkSnentg9T1/S8cE9plh26Z2uVtTxI
	d//zL2oEwiUJWTNHUzFfzCTt7arC88WfQtds49iACKyMW2LzKFrMtc3oC2pWIibN
	QEHokeb5Y7yrprSsbjNaq1J6Lc5ncW2xpgjukKzgyqfeXX7ynoVt1TZ+csbnPOHW
	vTyjDAR/nzd8FN/F8DeiLe8uiRdVSQG0UtEqHWyjzCSpsbFibyn0Iz9YlLnVcUXV
	hvVKm+X4k/Cnvz81dWqoyhYLlFhpRYBbA7OpsnRJn6zFgkbcm4epz3saxr08mQDr
	k3kB0rOvlRVSqpDStA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-00206402.pphosted.com (PPS) with ESMTPS id 4jjtm130np-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:42:06 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b50256700cso13160117b3.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 07:42:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349326; cv=none;
        d=google.com; s=arc-20260327;
        b=BbL5JXyebBQTMFnh3F1H18WapEhXhORu32FKjPH2bRjrGD6Upr3vTL7jPxQYsZrQ7t
         7yGLzTUFHR9h5P2tPq9rCRuoxKtJqx+xczS3KSArHeG9OI+ON6Fy+mmBIK91shLZo5+j
         B4b0wileP2bLUPf/fevLwoDa1TcFGeFUXk8U9vUr3d+YPU00GoxXaff5RIdsTCJZsGiY
         osWj7VXfIdGVB8zino9bUD0xgVUoC/E51UoSRO0VOI3eEtmflzVmilpN7QAE9Vs4ljwf
         EuJs2owZJxPUAEMpOej4QJltHWFLpsYeRrzA3Xep4gwSe0mG6R5hPQPYOPp+v/UdbyUI
         YWiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
        fh=nBkrnlQ1v+Lw+8fONRDAk7EsBRH9yWaRN9KqT5KhoJ4=;
        b=SsEfyom73d7/MK+12ALxs5HlhvR+k0VxwbwRH18QlZWj/gQaQj13+mZg6C/O4PRZ23
         KFcDy+R5Esuims0jKtyg8lNy/l47M1XaB19yHqvt6wVueFfBJTYnLaaaD0fWgQE6fzBC
         mDczyGlZN2RI/3tcf5/bD7rubT3qKS10pQRPDeFKVJZBe9qBs1xGWby9h93cb6eZ+uOD
         ZI62mIoyYLqDs9Y56gONh7HUUuoVGhjQceh+zUxzYFdzwhQOEx1eeNkmlShH3Q24EGeN
         YpFyA+Px4wjqE5k26Ysb8NdWvj3c9VRz8nVpOCi9Kfgk3nay5VyTKeiQqvuzPjb7n3iC
         1/wA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crowdstrike.com; s=google; t=1797349326; x=1797954126; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
        b=aU6nvKk+0GFqVfDd3MAX0pXmvQe7C4Lqilp1eT21mS0efgVssBiR2PQ7f3LaZWA2jQ
         4YVZ+rpM8kctlNAJS0RInZpoKZ/i9+yOeclptLQy61eFqdi5cbFKL36HwcNCgrv/qEG1
         llT93Eo4loR6SSUIQ1tV6UB1KHQn22WR/P9xS7NuTqv7sehBcnr6nDAjcDfY+498ntvw
         +m4utbEjIwlZFmS07NT1MYO4aD3bGYjSPiyG5DhvIDKrzT4v0KRET6hjbs9Fp4kK/k4l
         eDVqcUb5wq1eFxulbX6WuBCXG4jkZ5jYMVojGc92fhi6ObxpOt2DVZo0DQvCgpDlT6V1
         c3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349326; x=1797954126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QL6CFgc04EPZHuNO6xYULdsBVq7+54exa+edShkehXw=;
        b=rmjbpBXKrBo9Mocldeab6dJLN2mcS+0V+nmvlUbGXirLzeTXVYj59pZd9NdhIy9JYF
         40kj8+9NIp9oLOjMuOQtbKI9p3WvCDnJUZkaLovd1chFaiFRpZYV4nAAYUeWEvJgkU54
         +iPBZr4FwaibehPsXFUwkblhSyDgZlGb4B7uEHVLOBcSIpRPsR5F2HzWa4F/LcIPDPFO
         xKfrGrKaqojJBluF413VXVnvoGBVrBQ56kwjdr/TRHoVZk0XZYhXAlr3GhPyAd7ZwlLZ
         D1f7HlsVTr9eSevNv5rrOAfcFI7ehbAEgj056+3HPCldZ5PLvOka7NLUGUu+agPDOcP3
         q6dQ==
X-Gm-Message-State: AB4q+uEKHjLMCrGoTWtbp0GxcOj2fhUN6U+bgFSLWX/NYSR2Owa/P3yZ
	vsY5KoGei4CbF+TdgO+3KF2NSRJYlRgIEFHGWHNX99byS+G2wSfgzyEMzcvbzC8manoghJ83DFV
	YU7Rpt8zLhjeBAljkNYDJSGgyGny6NfKUA+R4aWSbtn6QR3r5EbDwE6K08WVL+bGSWvnBgQatUc
	Zv/Y/zZ6i1V6fcMS6uCmSlYdkcC9OXp4PTpMnzrAcCMpH8fysgymppDRg=
X-Gm-Gg: AZFdTZcHoUwdq1szJQyxj9yfZs8fI94shcPy96lIpT/X5pGxbxcX2Rtczhk4CcwzYKN
	XwYvSlQuzhtuEmfy8USZNjzGsmQbbxS8IQSqxFFse7grs7970WrHK65xFSsbqsCM39BGU+910Qf
	kRyX5zGWefcdIAUEcKvazC3Y+mrC14bO2vVtHUx6wDbembhIlJUeEDwbzM
X-Received: by 2002:a05:690e:4512:20b0:67d:b729:eed3 with SMTP id 956f58d0204a3-68093cf8fdamr659423d50.112.1797349325822;
        Tue, 15 Dec 2026 07:42:05 -0800 (PST)
X-Received: by 2002:a05:690e:4512:20b0:67d:b729:eed3 with SMTP id
 956f58d0204a3-68093cf8fdamr659416d50.112.1797349325013; Tue, 15 Dec 2026
 07:42:05 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev> <sashiko-outbox-269497@kernel.org>
 <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
In-Reply-To: <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Date: Tue, 15 Dec 2026 10:41:53 -0500
X-Gm-Features: Aa3M54rzpseSGX8WcZT7RhzNeqqqJ00CFSaPtpswwK0g4QUSuEbp5DytEooaeaY
Message-ID: <CAOu3gNii6Q3ccLLO7RdJcR3NZ6mA5kkZczTPf+ZdTFr4CVBvQQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Set map-in-map slots after all maps
 are created
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=ffs4WEQF c=1 sm=1 tr=0 ts=6b215fce cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=KZhmPCYDdY0A:10 a=VkNPw1HP01LnGYTKEx00:22 a=T2KQ53IYiC3MXPrxx8bB:22
 a=2KvRFfd_T_-xjmS8C1aD:22 a=VwQbUJbxAAAA:8 a=pl6vuDidAAAA:8
 a=yJNxQjedId5JspvQBXkA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX1HVMi+UOfn5N
 qZ3DWqnk72mQvFx0QBuf/SZ2f4lASXUPmv6tOMGQ+Bz6Ui//W+sEQzMMEvW+Y81i3NIVdhn57BV
 2Udkp2qk/CYOqx+mOMTtP47EVYvoHT3ndGZ9d8VK1pe9HEue3vkEM8xvLkH564AYPzl3eM8MrAl
 73YsBpODNzQjvWVGpsskg1CKHNOZpGL3Ofhln8Tm1EpFXq1evqBJEECM/6Y9gB0UV8O76u6gVya
 1+hKCBVHoupxUIdKNGjlKgJg3B64LCse/T/Y/m0RACi8SwG9gj35XdzPOxlVPiryPo5t2WKECt1
 T0GsCV3CcmzXjX9hoRgcQ8BskCPufUi6st31Hs1Q6TaUtNsaeMTusjUtghjUDVz2FTlNLcGHeTL
 5YXp96RXiVKTbdw7SNMkU3af1OgfUC+N718ocGR0mjiPpSp0wCqaDPS6cJcP2TFepqdSgeT5h10
 gUqV9TuTcAb/Y1ddPNA==
X-Proofpoint-GUID: m73XdKKXqSVlqZcwaiLimoXmF_k2DWm7
X-Proofpoint-ORIG-GUID: m73XdKKXqSVlqZcwaiLimoXmF_k2DWm7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX24h997USU7iv
 yHXwdxw7DhFSYbQeDB+nw9jH92qddwGtphUYMwoJcXbPQ4A94oP5guOnkNS5TI8Cqgq6lbq023o
 XyDsEyD0rzAovja59XHFTPM/53EEBE53zvAVSs8h9/KrrwUy6akR
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11997
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0
 phishscore=0 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On Mon, Dec 14, 2026 at 5:24=E2=80=AFPM Vineet Gupta <vineet.gupta@linux.de=
v> wrote:
>
> On 12/14/26 1:38 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] libbpf: outer map auto-pinned before map-in-map slots are
> >    populated
> > --
> >
> > commit 48fdbbc50fd5a03d8d27d01cfbee4f740cac68b9
> > Author: Vineet Gupta <vineet.gupta@linux.dev>
> >
> > libbpf: Set map-in-map slots after all maps are created
> >
> > This commit moves init_map_in_map_slots() out of the main map-creation
> > loop in bpf_object__create_maps() into a second pass so that outer maps
> > can reference inner maps that appear later in .maps.
> >
> >> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> >> index 11768129e5dbf..c8739b8013280 100644
> >> --- a/tools/lib/bpf/libbpf.c
> >> +++ b/tools/lib/bpf/libbpf.c
> >> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
> >>                                      relocate_arena_ptrs(obj, map);
> >>                              }
> >>                      }
> >> -                    if (map->init_slots_sz && map->def.type !=3D BPF_=
MAP_TYPE_PROG_ARRAY) {
> >> -                            err =3D init_map_in_map_slots(obj, map);
> >> -                            if (err < 0)
> >> -                                    goto err_out;
> >> -                    }
> >>              }
> >>
> >>              if (map->pin_path && !map->pinned) {
> >> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
> >>              }
> >>      }
> >>
> >> +    /*
> >> +     * An inner map can come after its outer map in .maps, so set the
> >> +     * slots only once every map has been created.
> >> +     */
> >> +    for (i =3D 0; i < obj->nr_maps; i++) {
> >> +            map =3D &obj->maps[i];
> >> +            if (!map->autocreate || map->reused || !map->init_slots_s=
z ||
> >> +                map->def.type =3D=3D BPF_MAP_TYPE_PROG_ARRAY)
> >> +                    continue;
> >> +            err =3D init_map_in_map_slots(obj, map);
> >> +            if (err < 0) {
> >> +                    i =3D obj->nr_maps;
> >> +                    goto err_out;
> >> +            }
> >> +    }
> > [Severity: Medium]
> > Can this publish an unpopulated outer map to bpffs before its inner-map
> > slots are initialized?
> >
> > Before this patch, init_map_in_map_slots() ran before bpf_map__pin(), s=
o
> > a pinned outer map was only visible in bpffs once its static slots were
> > set.  Moving slot initialization to the second loop lets pass 1 pin the
> > empty outer map while remaining maps are still being created.
> >
> > Loader 1                          Loader 2
> > bpf_object__create_maps()
> >    bpf_object__create_map()
> >    bpf_map__pin()
> >                                    bpf_object__create_maps()
> >                                      bpf_object__reuse_map()
> >                                        map->reused =3D true
> >                                      /* skips pass 2: map->reused */
> >                                      <-- uses empty outer map
> >    init_map_in_map_slots()
> >
> > A concurrent loader that opens the pinned map marks map->reused =3D tru=
e
> > and skips the second pass, running its programs against an empty outer
> > map.  If the first loader then fails and unpins the path, the reused
> > map stays permanently unpopulated for the concurrent loader.
> >
> > Deferring auto-pinning (and its retry/reuse path) for outer maps with
> > pending init_slots until after init_map_in_map_slots() succeeds would
> > preserve the previous ordering.
>
> This is valid and it seems this was also posted as part of a different
> series. This can be dropped if need, although the improvements with
> BPF_GCC are worth including from here.

Hi Vineet,

Yes, I've already posted a very similar fix as part of my manual maps
loading work [1]. Since I'm going on vacation for  3 weeks in a few
days, there's no point in waiting on my series. It makes sense for you
to proceed with reviews on your version, and I will rebase my work on
top and drop my patch once yours is accepted.

Best regards,
Andrey

[1] - https://lore.kernel.org/bpf/20261208212621.1900721-4-andrey.grodzovsk=
y@crowdstrike.com/
>
> Thx,
> -Vineet
>
