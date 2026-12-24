Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106452;
	b=i5ncaTP4/GR5W5SI+azu7vGNqifnQ5jRU2sOyga9B7LGFeDy8o9udzdLmEvzckOy1y9N
	 nEW0uDi9U9yoKAwEYgSZkuYbKSpTq55hpN3xQRnRWDXOhEIaaBFS5TBmbsDAi9XOiMawZ
	 IZE0IxqyYm3cMAkosBCYspz8J/ZykXGyHZMHDST4v6eh80Ba+Rski00Zc0A1lATWymnSY
	 Z4jV1qeiepwbNMDRJgfrtfoGq0YXXttMPtCijQ6LXSUBcMLgRjILwOf8k1USlLvYv1le3
	 zHZu7+L1bwhqfi0wX93VLrSPVoBZxslK9wu3ynHnBJu+iNbJd5cMQKrlGWOnXNvx2kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
	b=qqiYT2xU1QQMJAkWzfwuIYKpb+fWp2uhdyBQJKHhBAiA8g/YL3tV9057AqPRLYWE7jPO
	 UhACLWBFZwyRiR48xuJw4fYQhhd1dJS80KLsy9rpKcpU43y3Zt6emzzzsf8A2QLxYFQX+
	 IEmF7EElOnyVxuPDqWtnVPpDBn7pESM+Qc98U49WrvVBN31es4GtrWQErPV/stXN3Zaq9
	 w1W92kH5F7hK2xCzdGy4TAfXMGanr7s+tFXWdpKuqwyH8spkdN0jDkcPdCdygNLcIKnUq
	 3Tg9Np54cte2lQj64NN8NA6HbLRuu1wJjvS4cFc/wtjmI3Shdv8e/wIC4LdmTs+f03g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ka2uPxKo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGOj+Vzc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B6E606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B6E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ka2uPxKo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGOj+Vzc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93cS1143030
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=; b=ka2uPxKoWkP6TN8q
	QsYw5VZsSlganmvxXvs5J7Gy6TmjEK5V/nlJwqeTGMA5SU9IumcGXtcZxfJDdcFc
	dCb7PheD4p+KYBHS1iB80+N1MsV/CW9Vf3HnMlkLXXAypvbpv4f555prim32TuWB
	S1JjGjoAvPdfyE/1X5kB0js+8SlgNxZrteM+Tba4H7sXqbSDEEMdEw1yJBuCIcUd
	DIT4VCtwzgcvu3Je+Z8cvxv8qPAQr4BrjfMuFIrhpUYOcQCNYYUveGo4DZ/htBPY
	i9WwOLNp4MZuLvobG/iv+X1ZIHvw3UVz1qF2msQ7pGWJDB9lR3Fen+5LbElrzFWx
	Y4m4tA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2j9p5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:00:50 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so2751830eec.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 02:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798106450; cv=none;
        d=google.com; s=arc-20260327;
        b=G7lbXnYLpbf3U7pEEXCEXQ/0AOICcE7DTcaNJnUMHXn2VnyzRujzgm90+Be3CbkUc2
         +jF+xiY3zMm9L8PGArRl+ZmzcJ/le/7mgmRA9gEAwd4UE3mJsahC20F13QwmGcZLwYej
         9rCfXOHeq1Mkri8N4JwgFsZ87o6KdMxfJLXUNiUkExLa0QhygD5leEGNUCcVV7QmWRKA
         W+4FBJd5Gft+Iy6OEFLTJDI/ibRNdemQdy6lp3pVF6Bu4A9n1AkPY41BoqUo8qjPNpR/
         lcFOV6BSQzmnhiAshOqlBB8XNJjK1rUoeQs7DcgKFHW8mwXnvxifSEWvattOjK4vdhnD
         59UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        fh=rANrN/3hk86umBrqUGW2ZzBMt7gwTX9yzOKnq8HOCOc=;
        b=Nbp92WL2wblnu2snnUhNWzt25fGR3TdUmQ2ldG047HlcO1QEZsqXhRfJ/vTMDZDBnW
         yG2McArzo1sNgFErQOPfqDBkvkn3BRauWUYTCzrXzLqMEryqsjsazF4NwucdPelbGo6z
         FXqG3LIExeOZEU76PYwdd7N9lf+s/KcwKpcIfJjzjQ6ht7ugXvMQhojIuLYDxkrhGbD0
         gn8//yfUDU1RuP0xNjlO5tPAD/wG4vhFxdO+5w91m+r8KxaWjdoJ2wt5SYUtku7J9ZuF
         G4/ndhRm65mshd8qus7YYHf+rUN3rdwBQgKo6z/N5dJihKNTHVML/eIws07qnDfmKLlY
         AGAg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106450; x=1798711250; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        b=fGOj+Vzc5ahb/a+U8ZW7B10T+WeSXRA5AL99im4hmyzQxSiOJhTi7Nrf+w5ymmQ6Tg
         /NZBWryvorKAohW4NUU27pbyN2Sau988aN/nIsxY8tCe4KsbIiGwgtDp6XOaRMEs2LXe
         e3dzPFcTDnEB/DjfMcUp154dNwU7H/kngiXQat57WJRO1KiU9srYBEK1P5TioKWos+bP
         +sEB7i99Dig1M2BCGNH3Og7Caw1aTlo2rizNFbxIYbGDVoPktdf7cF3cTrx7fRVl29zq
         hAPy6zSnlO+OxaUoDfa8W0WEMzVBB83lcRogmxFxRlf/oQcCcljXVPY4B6bZtNshvbLb
         pr7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106450; x=1798711250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        b=bvh9yonVXQP1wOuPC3QJTa+tOiarsj3vltPMeA/mUSl3MUvdkpwRaRYR0dXSVL6/iA
         WkNIEErLOvTOC+my8CO1z/D0T3nm8joQNXTp2vHezWBZFuZPabMtSZa+UXiObqHxAuJa
         fjaxiIjPzI0wcurdW1jkSHLWlK1bPmgwNxyOdk9RykGG0N74yINKuxPb82GATCJdRtnv
         wkxnW/Gka1Ytc2zbIQebFpwXj307yi/uBPMbmqMxjvU+uIKthdqpp/1dZBP/XogTeZat
         aDFKVg4Ix2ua+sjg9ahIMvEIY7MwERtrVLOJ2nd91dlPJ7QydAQ05xMrrRTya3H0MKED
         M+NQ==
X-Gm-Message-State: AB4q+uEVfuVSmxCQHpjOLIpEXRpacXFoSt5/4RHtZaxVKmugHZzjzcns
	gwZrqjIvUvJMkcJzRhduYsxbJQnfthyDQ0t7kbZKy65KFwwoLsgqPNDec7++jVZXyd/YeD1O3sJ
	dWv1poUMunIWfm+q0f9eP/US5zCjYVEzGuVPOLEfXynz7fomQ3DdnHyuNyRBDsDD+UKUGsmTHZC
	6VmCTKDCwWRxHNrosk7NvJO1M6fXQ/j2j5chZBNeAlqmkTXRIJjqrX5mex
X-Gm-Gg: AZFdTZethVhSoLRdx+0e4kTsdu5tVqxnn+/muY8FjeOl0W/eBQvwEkJgEiiYb4dGyzn
	mD2N1Z26h4kI1NPAKbSuFXkKPPUz4ZPo1GdsDrtcNl7IenLsITqNiSCSVXOEl8hhLBDAo4QcXAO
	u3y15joKD10djaPvlEWC35kteOlBVvSUEXIKFehUEHsPPlL+/wXYYMRegYQ09bvLdbqw==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr3573473eec.23.1798106449501;
        Thu, 24 Dec 2026 02:00:49 -0800 (PST)
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id
 5a478bee46e88-38d19f9e351mr3573428eec.23.1798106448737; Thu, 24 Dec 2026
 02:00:48 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v4-2-a83e8662037d@oss.qualcomm.com> <sashiko-outbox-287152@kernel.org>
In-Reply-To: <sashiko-outbox-287152@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:00:35 +0800
X-Gm-Features: Aa3M54oOiy0Xb9byJ4GnLmLVAGX0zZs532S4YF-qu8PkH2-hvFCAKaBBEAvm3HY
Message-ID: <CABEgwVNm2LF-xJYCCB6HrDR6-7kn2eSGHLSSrVTSJpt=v+bc3A@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] Bluetooth: qca: add QCA6595 support
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX0rg1mYm+Xuun
 EZ/4MkvHqb8ma/50oa1K/r9aQNTXaLhSTGzSHKyVnr5TMdv/5A4v0xGYn65bWf12iuIhP0WL/5/
 R8YHL7oaOL1y5MPmNoK14SeCuPz7G9pqXugcpoYG0j/nztPlkRPrJbUb862hkrBq/1wDw24nKBi
 AuT0M9cWD613r2SAPpE/tSTFAy8fMA6SMGFhnyqImIVQtW8BuB1GU56cuIBJis7biDB08qH2chG
 eLrx9Jy3Oinf01b3m9i3vcY1ft2BQvsy5KgxXX7s6GHsBkXqF+uwL3bPQ7aVBXIC/o/oUs4O3wF
 LiMFloTSwWIHhK3D9LO11Hv6skrwcR8OsNPBTRU15pEVY2/siGxtaXxg3qrbnrGaTv7Xn7Rtf72
 6WB8dk9ulKLfZRYWGMZE2G+QLlvGMEQLaoXqEXyO4UChXW540w/uo4A4HUcnk7hCUXBW1eVUbF7
 M6Sxp51snIkLvoqtGBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX/Q8GpyzGffYD
 P9DN1XKF53CsJh4RKPQiCsIh+GadwhECY8yNUfIDYh78BiIA6UQVKUZUoS0N7PxPBgKouXgB1KY
 YrzIux8jJtCrvCQXC4ObvJMA5ztCfLw=
X-Proofpoint-GUID: hGnlce-Y9QFfn8hgHLEASa6YLBki4xre
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2ced52 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=LoyTDu7J0RRH--95-vAA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: hGnlce-Y9QFfn8hgHLEASa6YLBki4xre
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039

QCA6595 intentionally omits qca_disable_soc_logging(). SoC diagnostic
logging for QCA6595 is dynamically controlled by the NVM configuration
rather than being hardcoded in the driver.


On Thu, Dec 24, 2026 at 5:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] Bluetooth: qca: omit QCA_QCA6595 from
>   qca_disable_soc_logging() switch
> --
>
> commit ecc21d50e9da9479a0a587adbc22b83b175f8b71
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> Bluetooth: qca: add QCA6595 support
>
> This commit adds UART Bluetooth support for the Qualcomm QCA6595 (Genoa)
> controller in btqca and hci_qca, including its firmware naming, power
> sequencing handling, and device tree match entry.
>
> > diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
> > index 2b186de8f64da..7cc55852002a2 100644
> > --- a/drivers/bluetooth/btqca.c
> > +++ b/drivers/bluetooth/btqca.c
>
> [ ... ]
>
> > @@ -985,6 +996,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t ba=
udrate,
> >       case QCA_WCN3991:
> >       case QCA_WCN6750:
> >       case QCA_QCA2066:
> > +     case QCA_QCA6595:
> >       case QCA_WCN6855:
> >       case QCA_WCN7850:
> >               /* get fw build info */
>
> [Severity: Medium]
> Should QCA_QCA6595 also be added to the qca_disable_soc_logging() switch
> earlier in qca_uart_setup()?
>
> Every other post-WCN3991 SoC disables SoC logging after NVM download.  If
> QCA6595 firmware enables diagnostic logging by default, leaving it on
> causes unsolicited debug ACL packets on QCA_DEBUG_HANDLE over UART,
> waking HCI_IBS and adding avoidable RX overhead.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v4-0-a83e8662037d@oss.qualcomm.com?part=3D2
