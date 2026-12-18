Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797566053;
	b=jmbqWsDSxOA7Qzne7PaHrd6FamfM4h8roEfse25tQeF7FPLuTiKwEBHl2zsNyTCW6qEt
	 F67agXfCJ2zBYxwApMu4j5g10t9NgJeWH4DXwSoAZlUeaqpLSq+69uKhMSsVZlKokrfe6
	 9mlQOHNX3u20pmLovUNcWwsUKJ65j/GdHXBbiG6hIZADuJMqfO4AqKjmQpHZb6XhBqRZP
	 Z5UvxaQJEWhRrlVJ8s46E4/l/kp9B6XurJPtF9sIw/9vS9vKRkvdAAws4CZGDbRAVxT7k
	 eRB+dbmxj1up8HaZaRorYo6qgTMUXFmh4vfPsoVb7HvcEprXeVGMnc2F61D4GFR6eXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
	b=1ZqlIgXIx8OL+0V+BOanY672AWi1cKLetTilM1l5I6MOu0QzNskyXqizsP/ufUyZUbhp
	 NU22a64iayj+MPrNEknExstElsXb0C2k8uZZJAKTGA8U/HzmWSCCxkjzGM/F5rF6aAGf0
	 RV7lWksTvd0fe3fCV0Cbh5GBcv7sddmLdT/58IzQggjAz1DcxNX3RStf+3Va0yjI56UW4
	 WnTnxriNpcBB5HAKlDisaEptFkcBSV2AknkzoQ4UtUGDLo0fK6U+BvcMJAoSetGJ6oPwS
	 HcKbWjccYWolTvUb32qNRTa00huvsfE8PE1h00S4K+kNyl4CRvquiFkXzliYfzsJB7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5hTwVQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJhcBPO2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB8D606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5hTwVQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJhcBPO2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bleQ4144774
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:54:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=; b=J5hTwVQe2O6uVnE6
	RB8PvCMw7pm1htFLq3Gpy9r7AH2bWAdnSJhjBh/ZqBpMq9jfmKbacrKoG7gknfgQ
	rRERyWsIfVQGc0awKxdMVrO8U4MGMKtLK+rvSF12jZIzTaGmdNABNABgpkAbF3Zl
	AU6yztpaU3Huoi7nfTnd1nGpk3JF4PM06aa5qCyN52+IhV0O1o97cOBwcDQ8I6DM
	zhS3bAUJ9gYzBlRuJm2xl7evKUn401x+hCgzQpY+MNPElYTmdMZwZgpEqAhWYO9B
	EJla70+pni9cVF+aTRRKvOa1vW262Inph2lJaAXpJp7mx3ulCfZEY6OA9D1dVuPc
	PEB9Rg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h9nf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:54:11 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0cfe694c3so23230147b3.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 19:54:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566051; cv=none;
        d=google.com; s=arc-20260327;
        b=dpLIWQqOfnGZWPTwF3hdr+wc5EvS/dUJ3fqCOYUAulfFVRWWI/oSAI+IFUfDntE+TG
         NQnF5erO1b7mc1Cglv2t69CLNCrqoBIkyO3PNdcGt5qbZ97YXjKhkAn9aQNu+PBdt6HY
         igPdlcATnwauSRtrXxStOJtr7MenCM0npREobTsoLd8kV6dRti3Ap/evzUjII2Zsd5YS
         4TCdMMhjfHadZVdNPL4au7d+/j5RYNXLUOdERFh+HLpLy3QwVRS9rKhXxZccxVr/u/Go
         jzvBYQlLKclTKIVNnMbs5tvcyBj6OXW8PfO0UUXENUvX8R9Dhi29uJ873oKk+wZnBkdg
         V4cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=AMI+7C+v6mcPmnR9gs9t4tpVDe+NM3YCuAPKUzxI8eqI49utmdEF/AW2a1Lqo0auwm
         NaUStVHwanNblz0UDydl00xhJRPt7zp4iI8miTaD3gOWqXpUc2iodk/XT8Kn65H8EBWQ
         M6YA1rFE+dIj2iXYmJGHC3aRY5a34FNgiK7K3lhXo2sMR7k4e7TP61+9v6Z5sBlHREWa
         ENPP9BGB6NNXopRteLz5HfXuAXoDHb9eHLyP0YZwuEDgmr6V5nYD5ssAlgmp9UYVphZM
         q7m/10791mXLq0SI0q2+dpDYugR6XZUNL2ROoT3xGeyVgvJHJT0G75fZlCuJ5hVT/We8
         WQOA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797566051; x=1798170851; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
        b=FJhcBPO2dccFRNT/bL2TK2kcHzyDyDBqLYa7k6g0GVeWH6zY/tLAibrplPRq4V/luY
         ZG4yNM4t8caXThNSDjpjDABE2z9AqxAmssEiV/tuoerfahzvgaUUzs5iy4GD+hBxUPeH
         RPnl4azgWBBUqPdKgsH3Uorqt/BgzrUKPWbatbWwPOTFvBRSdpiizyhJ578lgLMdXoJF
         723RQsHK34r7V1y0Cdye1k4nUlFT9vKgBnH0wn1xYoEkbOu3dBveHRyk64j5BY2PgD1x
         Y32BQGGeU19OxunbMgSETyKKVmjBchsCyExJHAynBlUixe51JESrxGnYbollvlW/r0tm
         dESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566051; x=1798170851;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
        b=lcML0yxbjikMO2FdzcOhlR1nmycSpCbbLxERypjY1kGhFNkrpYfcapibm0RIl/x3Eu
         rAK/OozEVTLr84ReE3Wqv+rBB4HhSOG2ZN6jrjfsRFWscGb9crZDqY6M066WHyNHTl5Y
         x5zp0Mh58VJtECemVF6N3MGP1qAszBd9QzVSdT8cC5ccDNkUZOFf8ykHynNEbaABXRV6
         SAY7YFpQhHqdt4EXZiFqzsH0assdmZIrnjQIoTK83e31WK1rH8jAHkJ5Up5LASiP0d32
         IJOWdEYIudp+tnnF66lgx2371BBxJR58XO4rRu+iufmhykfV5VRmqmSukTtTrBSZsrhj
         JAIw==
X-Gm-Message-State: AB4q+uEAVz7jY6wPXY5N8i+pvhyLmHFcVka38lbuvptvCmx7jvHMP5Tr
	3lTYfbgTi3CcfZQogP2ySgHnwBVh69Dt0zt/GlM5GeuoQI4WnqRXlBqvPlST6/5XYeB2xiQbEfJ
	b26vlUCNlz8x149GvL9vXHC4o/09ILEgZb1QdHortkiOBWDuu4cpohyzhXE27l//4jzyLWRy78X
	EpQTNGeBz3RDwBaMWXDiEma5IXS1qNM8HcYdBT9gj1EecroPpJr2+7Oqgf/P4=
X-Gm-Gg: AZFdTZcKel5Xp5hoFKluTCD63NPaiAXB69IFOafsYfpvtKVcAlMQzxmkYcbHAvGCLF7
	eNY+0K+iJDhYOxxSyNtywJsCTOCLIMcjQI3uH+u5dsI5KhfZixtOhnHsLc0vC1PvnOxLjRFhYUp
	Atj44N2ndl0SU3RIuTokTQY0HWukSt7etdKVxah7LhRwAttBBcWrq7T/5njJ9+QLb+spy7
X-Received: by 2002:a05:690c:a84d:10b0:8b5:6339:20d9 with SMTP id 00721157ae682-8b7f3b2eb50mr2617867b3.40.1797566050637;
        Thu, 17 Dec 2026 19:54:10 -0800 (PST)
X-Received: by 2002:a05:690c:a84d:10b0:8b5:6339:20d9 with SMTP id
 00721157ae682-8b7f3b2eb50mr2617797b3.40.1797566049984; Thu, 17 Dec 2026
 19:54:09 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-2-fe594aaa9653@oss.qualcomm.com>
 <sashiko-outbox-274825@kernel.org>
In-Reply-To: <sashiko-outbox-274825@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:53:59 +0800
X-Gm-Features: Aa3M54punxZXWyZMbgTV4WfvsPGupLECGkEZKMsFu60GgC_cQ5YJ3wdAD0N6oKM
Message-ID: <CAPTcHHQBj4ryO-XNzp7jzq5Xym3nn-gc8cmhT-mtuJeTqvfWWA@mail.gmail.com>
Subject: Re: [PATCH v8 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfX3wAFblw2AfNv
 25IFZVD7jpmkcVZQTi33Mais0GwcE0lTK4ctv5GPLBlgCo3wi6xSvEbfZIGmuq367dKrYTkCq13
 YMu2d/8WPLZFXO34x89/2lGzcZqJ96GNVRWpj83Uns/aQrMRZAi90MOoRu8gMUH2HVtuEJPdc/E
 wcL2wRFqDG4uO2FlQj2PyAj/57V49cruQeRDIJ0ROlbhk1+RcNEExPLRKwYghsX58TGV1OBWx4e
 +b5cE1feGCBPUcl+bc80MK5N1yIJ75F/NcWMbBwAptfAdvfQS8JeA+zy2E9UJ57tt8J83pXoSCk
 Sv3PJYoqFd5xuaMIZggRE2VBoC/0r2Kagnp/rzve8mNL2ctjG7AiRaxxs0/RKsvocPKnScBrLe2
 80XczREIO0vxf4ZfpXp9N3Xk/X7VbuzfA59jCP+q+9st3jUzNHDPz4Fv43OIw06lxxJJKpSr1Cq
 X/W2f6AWAXLjDLdULhA==
X-Proofpoint-ORIG-GUID: ASESp7ujDrm55Im3VXliV3M8CyCNdVE1
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24ae63 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=U9CEb8kDdTbB_b4XC8gA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfX9qiPLYoZI20G
 YQLaMISPerHygmTboFGhP2F+6/wGujlphp4Ll2YvsLMrCWRsYmPWeJgAD4oiqspvPVyKmD26FJG
 2aVQnLnsg0YKd865SzGbEmtAfgQ7NoI=
X-Proofpoint-GUID: ASESp7ujDrm55Im3VXliV3M8CyCNdVE1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180015

On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
>   module unload
> - [Medium] nvmem: qcom-eui48-addr: legacy cell coexistence breaks sysfs
>   and defers probes
> - [Medium] nvmem: qcom-eui48-addr: malformed double-@ sysfs names and
>   label EEXIST risk
> - [Medium] nvmem: TOCTOU and unchecked reads in qcom_eui48_parse_child()
> - [Low] nvmem: qcom-eui48-addr: pointer packing causes 32-bit vs 64-bit
>   DT ABI split
> --
>
> commit 4802401a0668e36123b7b7e10d85c471df5e4ea9
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> nvmem: layouts: add Qualcomm EUI-48 address layout driver
>
> This commit adds an NVMEM layout driver that reads 6-byte EUI-48
> addresses from Qualcomm QFPROM using a per-cell qcom,byte-mask property
> to select and compact physical bytes from 4-byte-aligned reads.
>
> > diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kcon=
fig
> > index 5e586dfebe47b..75b068e9f4bb8 100644
> > --- a/drivers/nvmem/layouts/Kconfig
> > +++ b/drivers/nvmem/layouts/Kconfig
> > @@ -37,6 +37,17 @@ config NVMEM_LAYOUT_U_BOOT_ENV
> >
> >         If unsure, say N.
> >
> > +config NVMEM_LAYOUT_QCOM_EUI48_ADDR
> > +     tristate "Qualcomm EUI-48 address layout"
>
> [Severity: High]
> Can unloading qcom-eui48-addr as a module leave dangling
> read_post_process pointers on the parent NVMEM device?
>
> qcom_eui48_parse_child() installs qcom_eui48_post_process on each cell
> in nvmem->cells, while nvmem_layout_unregister() in drivers/nvmem/core.c
> is an empty stub and nvmem_cell_attr_read() does not pin the layout
> module.
>
> Once transient DT consumers drop their cell references, rmmod succeeds
> and any read of the world-readable sysfs cell file on qfprom jumps into
> freed module text via __nvmem_cell_read() (use-after-free).
>
> Reloading or rebinding also appends duplicate cells (leaking device_node
> refs) while nvmem_find_cell_entry_by_node() still returns the stale
> entry, and a mid-loop nvmem_add_one_cell() failure leaves partial cells
> behind.
>
> Should this option be bool until the NVMEM core pins or tears down
> layout cells?
>
As commented in v7: this is pre-existing nvmem framework issue which
also valid for U-Boot env=E3=80=81ONIE TLV=E3=80=81SL28 VPD drivers. If thi=
s need to
fix, better to fix it in nvmem core rather than change this driver to
bool which mis-align with other drivers.


> [ ... ]
>
> > diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/la=
youts/qcom-eui48-addr.c
> > new file mode 100644
> > index 0000000000000..56dd8d3ee440e
> > --- /dev/null
> > +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
> > @@ -0,0 +1,233 @@
>
> [ ... ]
>
> > + * Plain fixed cells (chip IDs, calibration data, etc.) that do not ne=
ed
> > + * byte-selection belong directly under the NVMEM device node alongsid=
e the
> > + * nvmem-layout node; the NVMEM core handles them via add_legacy_fixed=
_of_cells.
>
> [Severity: Medium]
> Does mixing direct-child legacy fixed cells with this layout break sysfs
> population and defer unrelated consumers?
>
> When qcom-eui48-addr loads as a module after qfprom probes,
> nvmem_register() populates sysfs for the legacy cells and sets
> nvmem->sysfs_cells_populated, causing the later
> nvmem_populate_sysfs_cells() call to skip all EUI-48 cells.
>
> Whenever the layout driver is unbound, disabled, or fails to probe,
> of_nvmem_cell_get() -> nvmem_layout_module_get_optional() returns
> -EPROBE_DEFER even for consumers of the legacy cells.  Direct-child
> legacy cells are also deprecated per nvmem-deprecated-cells.yaml.
>
Mixed cell support will be deprecated, will post v9. Detail
explaination is posted in comment of v8[1].

> [ ... ]
>
> > +     if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_L=
ONG) {
> > +             dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer =
packing on %u-bit kernel\n",
> > +                     child, byte_mask, BITS_PER_LONG);
> > +             return -EINVAL;
> > +     }
>
> [Severity: Low]
> Does packing byte_mask and byte_shift into info->priv split the DT ABI
> between 32-bit and 64-bit kernels?
>
> The qcom,eui-48-addr.yaml binding defines qcom,byte-mask as a full
> uint32 without a 30-bit cap, so a binding-valid mask with bit 30 or 31
> set probes on 64-bit kernels but fails with -EINVAL on 32-bit kernels.
>
> [ ... ]
>
> > +static void qcom_eui48_parse_child(struct device_node *child,
> > +                                struct nvmem_cell_info *info)
> > +{
> > +     const char *label;
> > +     u32 reg[2];
> > +     u32 byte_mask;
> > +     u32 byte_shift;
> > +
> > +     of_property_read_u32_array(child, "reg", reg, 2);
> > +     of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
>
> [Severity: Medium]
> Can a concurrent DT update between the two loops in
> qcom_eui48_add_cells() leave reg[] and byte_mask uninitialized or
> bypass pass-1 validation?
>
> of_get_next_child() drops devtree_lock on each step, so under
> CONFIG_OF_DYNAMIC a changeset can add a child or alter properties
> between the validation pass and the registration pass:
>
> CPU0 (probe)                      CPU1 (OF_DYNAMIC changeset)
> qcom_eui48_add_cells()
>   for_each_child_of_node()
>     qcom_eui48_validate_child()
>                                   of_changeset_apply()
>                                     remove/modify reg or byte-mask
>   for_each_child_of_node()
>     qcom_eui48_parse_child()
>       of_property_read_u32*()     <-- error ignored, stack uninitialized
>
> of_property_read_variable_u32_array() leaves out_values untouched on
> error, so ignoring its return value computes info->offset and
> info->raw_len from uninitialized stack data or unvalidated values,
> allowing out-of-bounds MMIO reads in qfprom_reg_read().
>
> Validating and parsing each child once into a temporary array before
> registering would eliminate both the TOCTOU window and the unchecked
> re-reads.
>
This concern is answered in v7.

> > +     info->np =3D of_node_get(child);
> > +     if (!of_property_read_string(child, "label", &label))
> > +             info->name =3D label;
> > +     else
> > +             info->name =3D kbasename(of_node_full_name(child));
> > +
> > +     byte_shift              =3D reg[0] % QCOM_QFPROM_WORD_SIZE;
> > +     info->offset            =3D reg[0] - byte_shift;
>
> [Severity: Medium]
> Does falling back to kbasename(of_node_full_name(child)) produce
> malformed sysfs cell names with doubled @unit-address suffixes?
>
> On FDT, np->full_name keeps @unit-address and
> nvmem_populate_sysfs_cells() appends "@%x,%x", yielding names like
> eth0-mac@0,0@0,0 that violate sysfs-nvmem-cells (nvmem_add_cells_from_dt(=
)
> uses "%pOFn").  Using of_node_full_name() as ABI is also undocumented.
>
> "label" is also undocumented in the binding, and aligning info->offset
> down to 4 bytes with bit_offset 0 lets two cells sharing a word and
> label collide in sysfs with -EEXIST, causing nvmem_layout_register() to
> call nvmem_device_remove_all_cells() and wipe all cells on the device.
>
Both full name retrieve and "lable" will be deprecated. Detail
explaination is posted in comment of v8[1].

pw-bot: cr

Best Regards,
Hongmei Xu
