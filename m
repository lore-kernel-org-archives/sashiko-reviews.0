Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253860;
	b=DFhaWnoEvORNhzrE6iB8LQJZkurPiY7DPWOIsCA/Pw3G8pX3hzBRRc/qO2s4zTazg4L5
	 uPYAhDKHM7Z1+TlexBNtj+mEKmBowizHpBM9myz8eoTpkt7iZPPQv1ghBIJDodi7KAKML
	 UUBHmgYklxjv1mavKbQi33o6NmDT5uXeTP7neXLsz1Xvcz/KLgGRA8U58vTvnuVsUORf1
	 o+45mr6gnklXwDpM9JznNH4ZSL+kOzzXM2L2b8lxsrAKAYtLHLiqTHzOkr2DzSgTpNUrL
	 DhzlNNHJNqpDKDuWo5jNvmxFbZ8C8SSXC7rlHLUiv9EJluU03tmXnH2nYsSnd3K36Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L74XPVxL9Xw9PpoXxSDJyOJj1XsKPex7FHjG0bl3NTw=;
	b=3ywS50T6Wf97meP2Bmc7oKnE4Ru+MsN41myENqUvTGis2l5l5455FfGLmOSHGliOj4xc
	 E665YnQzwxK8Cs2kbsD57U9GWxTO3DfGlIAU3MzeifZ5XvCAOgRYJbfw1XkezH98W851S
	 r2kZhyZqcloKpOhWbv7JdJXyS901jPNgGsdzeEaXNA+rKDf6GD/9XDaqb1iZtHP2Y68Es
	 o75eFFUTsTgOkLP86GqTDtXuC7QHIWwW1lmYBirXF0987Y4rh70SAstk7wVqWsiTE2MPE
	 dEZTbzGVlIpfPAMCfZ4skhtSMxDz+Bx6rl304yLKoZxuLJ4+/L6TOI+TZdcebUWgrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IZq0lZBF;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B95B606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 02:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B95B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IZq0lZBF
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ2shMw2647351;
	Sat, 26 Dec 2026 02:57:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=pp1;
	 bh=L74XPVxL9Xw9PpoXxSDJyOJj1XsKPex7FHjG0bl3NTw=; b=IZq0lZBFCWNT
	AOs1eY7BuvGNdPpgnkclJs5vBOB++n2DjZzzHqPmYTqKf19OHj/88UiuRe+CNv2F
	Z6t8l3qgPYdAOGgBd1rc4hLCC6EeqDli97UX5JMU6a3W0FXVJ3DqZeWn72XfqjbB
	5S3xAyi7fBp9d7WINT0ZzX31fpqXYQUSXkjkfPVYIbnRK/dz7LzNADRZU6VEI7tj
	44pLdYCerDpcqVCrN4Ly8WdEbBOoFtCOh/ZkWHj4DCEK+UVTUvmO5SH2MF+wxb6N
	/AHMukMgogGIVvv6oT/kZiU3LMhY559UOuy0z4zQ5UlXlZanBKO9IgfVgRF0NNzD
	HGVPepLh3Q==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeeg08kh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:57:22 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnimQ1833172;
	Sat, 26 Dec 2026 02:57:22 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jskrh2q72-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:57:22 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2vKGl8586138
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:57:20 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11E7E5805B;
	Sat, 26 Dec 2026 02:57:20 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B21C558059;
	Sat, 26 Dec 2026 02:57:14 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 02:57:14 +0000 (GMT)
Date: Sat, 26 Dec 2026 08:27:13 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Hari Bathini <hbathini@linux.ibm.com>, kexec@lists.infradead.org,
        Samir M <samir@linux.ibm.com>
Subject: Re: [PATCH v5 4/5] powerpc/crash: Remove obsolete update_crash_fdt()
Message-ID: <ay8tCS9MeyGyuih8@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261226014100.240260-7-srikar@linux.ibm.com>
 <20261226014100.240260-11-srikar@linux.ibm.com>
 <sashiko-outbox-288594@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-288594@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2f2d13 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=_7hWAJSXIzPmeVe6jlUA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: HxVnVSuuBfOHpywWVxev0SvGVezG8tq-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwOSBTYWx0ZWRfX0XG8QUvkKIJj
 C2QRVJAabR0qhtihwF7SNAvq1P+bJIrqnGgk/JMju5wf3xtXiDkG1GoUndOBXxOwGyPxwDaN4Z3
 5ki+LS693AWR16QiBU5qJiH8TBPpehTRPRLW2beV1Z0KpEJyQzWHV5PouP2oC6mSVtH0Cc1lfJh
 KDMUw/z6bAj6pAyBw3iJ8w+QnZJgTDk25T79r7dRByRsta+3YSxzFId6gJHTjisgbyTLHZGmcLI
 3hZGntPeFQrAXEGalzz+P+MoSRUXbrB9MrpkjXfNpozsk0PIYkuTahZKERULkoj6+jqHwnBKayx
 Xs3YhqMOTziGb6U4LYdxZaPGbqq6UpRrW5L4oXyy+IMy3K8soxh/sVFUbd/DiX77N3boSn7amzs
 jVWuDBJIWM/16b7b2TZqbxFXj5kj+IJvG/aBFmd65DYTgR/CZHmLXFPZbNCrMgCV/s8pFa78KUl
 H7cHV2Qn+8qsz8aF/lQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwOSBTYWx0ZWRfX383KTFcugxey
 Feb4b7UFydB4rrfDt7ZlywWNha+CthoTGUARYZWfBX1YJ7mK1jxjQtO2iC/rUgJ0fsagilRlJG7
 7Kp6qQgwHR05S0RAxuw86XpLhJrwBEo=
X-Proofpoint-GUID: T5Eb6eIYciobC0OP6dSOMajv7t5pmBIw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260009

* sashiko-bot@kernel.org <sashiko-bot@kernel.org> [2026-12-26 01:54:41]:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] powerpc/crash: removing update_crash_fdt() leaves crash FDT
>   permanently stale
> --
> 
> commit 4c025a5ea3ce9315fab19fd524ab07a2888b3b3c
> Author: Srikar Dronamraju <srikar@linux.ibm.com>
> 
> powerpc/crash: Remove obsolete update_crash_fdt()
> 
> This commit removes update_crash_fdt() and get_fdt_index() from crash.c
> and skips CPU hotplug events in arch_crash_handle_hotplug_event(),
> relying on DLPAR CPU hotplug to update the crash FDT directly via
> crash_update_hotplug().
> 
> > diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
> > index 0ef10e39ae491..605cd5e095d90 100644
> > --- a/arch/powerpc/kexec/crash.c
> > +++ b/arch/powerpc/kexec/crash.c
> 
> [ ... ]
> 
> > @@ -640,8 +578,11 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
> >  	switch (image->hp_action) {
> >  	case KEXEC_CRASH_HP_REMOVE_CPU:
> >  	case KEXEC_CRASH_HP_ADD_CPU:
> > -		update_crash_fdt(image);
> > -		break;
> > +		/*
> > +		 * /cpus device-tree nodes only change via DLPAR, which is
> > +		 * handled directly by crash_update_hotplug().
> > +		 */
> > +		return;
> 
> [Severity: Medium]
> Can removing update_crash_fdt() leave the crash kernel FDT /cpus subtree
> permanently stale when a DLPAR update is missed?
> 
> crash_update_hotplug() retries kexec_trylock() for about 100 ms and drops
> the FDT update if __kexec_lock stays contended, deferring reconciliation.
> kexec_file_load() holds __kexec_lock across update_cpus_node(), digest
> calculation, and segment loading, which can exceed 100 ms:
> 
> CPU0                              CPU1
> kexec_file_load()
>   kexec_trylock()
>   kimage_file_alloc_init()
>     update_cpus_node()
>                                   dlpar_cpu_add()
>                                     pseries_add_processor()
>                                       crash_update_hotplug()
>                                         kexec_trylock() fails (~100 ms)
>                                         return  <-- update dropped
>   kexec_calculate_store_digests()
>   kimage_load_segment()
>   kexec_unlock()
>                                     dlpar_online_cpu()
>                                       arch_crash_handle_hotplug_event()
>                                         return  <-- FDT stays stale
> 
> Previously, dlpar_online_cpu() triggered arch_crash_handle_hotplug_event()
> -> update_crash_fdt(), rebuilding /cpus from of_root and healing any
> missed update (including a DLPAR event racing with userspace kexec_load()).
> 
> Because ppc_crash_update_fdt() only applies incremental single-node
> updates, later events cannot repair a missed CPU node until userspace
> reloads kdump.  If the system panics on a missed DLPAR-added CPU, the
> kdump kernel fails to boot because the crashing CPU is missing from FDT.
> 

The bounded retry is intentional to avoid indefinitely blocking DLPAR
operations when the kexec lock remains unavailable. Modifying the crash
image without acquiring the lock would risk corruption.

The old CPU hotplug callback did not guarantee reconciliation either. The
generic crash hotplug handler used a single kexec_trylock() attempt and
returned immediately if the lock was unavailable, without retrying or
scheduling reconciliation.

A subsequent logical CPU online event could trigger a full FDT rebuild and
incidentally repair a missed DLPAR update. However, this depended on such an
event occurring after the kexec lock became available. It was not
guaranteed, particularly when CPUs were added without being brought online.

The new implementation updates the crash FDT at the point where the
device-tree topology actually changes and retries lock acquisition for a
bounded period. This improves the normal update path, although prolonged
contention can still cause an update to be skipped.

I agree that an update can be missed if DLPAR changes the topology after
update_cpus_node() has constructed the FDT and the kexec lock remains
unavailable throughout the retry period. This limitation is explicitly
documented in patches 1 and 3, with full reconciliation deferred to a
follow-up change.

The current series prioritizes safe crash-image modification and DLPAR
forward progress over guaranteeing immediate synchronization under prolonged
lock contention.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261226014100.240260-7-srikar@linux.ibm.com?part=4

-- 
Thanks and Regards
Srikar Dronamraju
