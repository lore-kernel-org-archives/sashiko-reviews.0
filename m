Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797730006;
	b=M5GRjPypm0G+ynvojd43a9jW+rtGo+0ZfSufhetd0c6vRb7GCFbIu3RHKz1yw6ZXPEIk
	 ZQRSq0++ZKJq5UTGe/rxw/U9vEBeotvYwthMRd1EyZBQxJIU4yrStgeRqNlqWI4vYK/TV
	 wdZmt/XC18i0KWwlSM00qw6T+TcrAp2lAvIuclNDvJVXDS8ZhoKYX2lzDPZOCo8ll13Vh
	 6D4s3FAtltt7qkkKun21rjiy4G3Hc6dxC+VkwR+G6faZXRnXj+9okXeYdoIEVbvp908oH
	 H4RzZZMRedMAi9rpQ+nbpLeghlly1c6j//qv3bafmWdo/JoIGiNwDtPYNnjRC8NbdIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730006;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9yHr5efPy/JKb97fAaRzeNjU02q7ss6xOqljSSE7PYM=;
	b=gjdnS8X+FfIU/Zyo8QKPjenECpOC04Igklq+MuwBX9OuHNmJZKd7bDSlo/BhvS2GkwMm
	 LWzRNuqW9B7vdgM8iLmh5jd8fybyvll2Q/eJTUjm738ltl0IqAd9AGwUJ9LXnxBrpTqe4
	 5iLxGWsqaHgNabmdmKVxcEb7/K1ptVsovOVQT0U36YKEWaJrjYz1313teiRtlzBzMkY88
	 5uEGyFBRgybKWipCvLVAYk80cgPA98YUpIrvqMc6dj7ROovNW511U3bgNPx09Bik8ikVf
	 aYdzbYCmU7Lu0YM/F/gVnPsu57wbBR2OsbmO8zQjsjkrsPC0Pdasos5dv1uA73fdtvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XmzaQSfZ;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=pirPwrq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BBB606A32F
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 01:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BBB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XmzaQSfZ;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=pirPwrq2
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797730006; x=1829266006;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=XLhlIwW5QES4JHog2fOTCVVFntCEc4zCybD0CNf+pJE=;
  b=XmzaQSfZ9FmB42UM7iKWuxtvhC2e3OjWGgzn+RjoELSAsidDD0J61lXU
   sPs54jtOD18hMapf9EfY7WG8/mANGfU+1zdGsM+3Oe9576kNF9QXlDR38
   eoH8TscYPoNkOhAGb8GdPzaqBDd2SNzicbIXin9fjOzmCUT+xUDnbqyON
   dSX7QF/o86S+yCvKA4JP+peP99r7YqiEsjYt0vfhQ6qd9KyBU99UFRduN
   dR9oTZb8zTi2237t/AW2zB13a3K4l5L5esOuPHDkxd0PITHyskOhfsFwM
   xrCyiQ2S/UAJBRknJQI1q6+CsozgWVV5R1UYZDhNSUL0m/8L0YhE6ih3U
   A==;
X-CSE-ConnectionGUID: TJeFhBQdS5GTQCObmXGGpg==
X-CSE-MsgGUID: puEnGeAHTMiMb+leYhRLPw==
X-IronPort-AV: E=Sophos;i="6.29,115,1794844800"; 
   d="scan'208";a="162163270"
Received: from mail-westcentralusazon11013028.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.28])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 20 Dec 2026 09:26:39 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ta8+PD3Ag07V1gJYXwyOBjWtP8cwDBhWVZ/BxbzSFJpzPRi5nvEh6FvoOaTw8Ru1fNjefZV03anm57XwJqfHxlLmRH8Cya/hqmBXXn2C9RKu+LKNxbOLRbzqvJYUyqFnzNt9YWaqcZ0IhjYaLdb5hHFCPFjhc7w3TmeLeDgcttcyH1bTvspbqD9Nkn3q7+rhSQmNVPqy98VoQcr2UmU0TcEAnr4WaM5FR+M3MoJf7L+aJzFw7q9Tmw9xxC1534vmu0nE0y+jvRw9InWGQHN3oZSch4+8TGzrowIChT/cHfPSDkAo2mdAGRvBQQgmOd2qhnhGZzeDFN8W+OtBCJssQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9yHr5efPy/JKb97fAaRzeNjU02q7ss6xOqljSSE7PYM=;
 b=AzRa3enPblUuZfO2TUSUqhh446K7TZYxnjTb0en0YzMebW7bosxMjUBMaLYITxi0Mcfkp4YP/cc0JfcpGY1vnCvOMqv790d70ZTiTuk8mJaWEHfB8n441CnV7xsMXcHv9kGDbLpaCnDVV8XPbt/VWqvi4+cTqLXKGPRW7/R58Ux+9qPNBneHNn8IddvPhk1UBu9ECqPWSeaDt6iRrU1Eo4QwyWyaz71osJ3R7vxCvpzDLB/XHqP+S+RcN9UiaL/Mm++wIMZL66o0QDSyDAR7Iqdyqh1YccX/kioKdbLKHxgVZTlAd9POPorUZeM1NCCEwRpqUZWZRVsQTRhRPPBdug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9yHr5efPy/JKb97fAaRzeNjU02q7ss6xOqljSSE7PYM=;
 b=pirPwrq2u2DJOVeHkecmbQx+BaD2KtXsn5O8HMDoJGD4c3XTib8N0ARCkTl9tfYiXpyYxA4FyhOVNhHWV2Fm/+K64nrhqASXu1gPi6Ec6cXyYGOKqZ8rWVQZY08TxnLTCLICsJY8eyS01O3/62BJo9U3AkqG7V6LFiPOzwilDR4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by BY1PR04MB8752.namprd04.prod.outlook.com
 (2603:10b6:a03:535::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sun, 20 Dec
 2026 01:26:37 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 01:26:37 +0000
Date: Sun, 20 Dec 2026 10:26:30 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v4 3/3] nvmet-rdma: handle commands of established queue
 outside the CM handler
Message-ID: <aycujbfTEY5pt2rm@shinmob>
References: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
 <20261216022639.1927754-4-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-271896@kernel.org>
 <ayISQB_nkmoNkgNa@shinmob>
 <ayTm0IFBDYF0m1Up@infradead.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayTm0IFBDYF0m1Up@infradead.org>
X-ClientProxiedBy: TYCP286CA0135.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::19) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|BY1PR04MB8752:EE_
X-MS-Office365-Filtering-Correlation-Id: 101acb7f-cc45-40f8-758b-08df5e384a68
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3Ewgt/UHwlFdccRXCJBOQ/d4A5+jbOAya48FSIu20cqVldgrgWfuCMdz64gbZTxCud0DZhktwWOLWTbkC3ULfqR4O+ZsLOsv0J8k3zBL3wLGQ4VYdD2XyQB1EnMu2DYcL6y4dZqMYjefN6Q+NJuSrLhTUHN+AU7+nsbZdiZcdLhsL4rwmCjF/VNeUnzozNnslgB3raTWLMto7rvpbXGlsYRy3EdZys2MsD8pfx/hptQCpnhedgZYs+Bk3bo26JdbmORpPMkhde6hHBzYBDncfyHzNomV3SeTGIYYjoz09MLmS/Apuzf+w0azNcwH9q76uhDsUPIuRDg8I9ycRZ2IGvyzuMd35RAfnaHcXefWbbktoeejIs/TxKMiT5fHMcGTymkc2l3kzZnrEoK3iHjNHVnJeVMOL5xqMfqzvFJFi3DxXo7A7evLj0au7JmliozqQvqdCH5OLsOusu0Tx3jpz1DG8xtVcL8FKYIJWkGGWdGwGTvnRs4hqI2QDzRTAP1eqcm02XFepkU7lrmUthVu4La40HtFaDH/Q7QRm22w2TMPfX5p8h+9MmTTBdgLFizXUSkvJN4YFcd2F8It9Rjgf4Vbw+CSNjU3uCiR0YRAK25T/09qUQwlenuLhT7/EXZqMbf7WLQnz15M2mSIVT/W0m1V+QlhCg5nK6eDAQKAP5s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6lRiLr4Di1TdsGBDbmHqxnAaF9TiIlLSCy55Oq0hSZ4ra91KgMEd1b1AeATf?=
 =?us-ascii?Q?dN1Wlric0w9P9xiXII/QqOI052RjLLVfRxKV15a9rqb5fphAMLiVfV7u1MVO?=
 =?us-ascii?Q?UPtbVIUio0tgMt1XkrA8Tw7HlhATkH3pG0godfFNj3u0mX4o8Ych+JDT+rhG?=
 =?us-ascii?Q?Qva26LdkcElJmSkyrVKaACoPY0hj4HBcOm5GNV7kwivpC19EUkW+fVqcRnC6?=
 =?us-ascii?Q?2wzrslyitrGVZyPh2o/q7VymfWeNwMuJ+cKJD6DN8CRLu2BQQqfA73LnfP40?=
 =?us-ascii?Q?kzkwuT2ErJSmpxS3LgiRYCHBpKR7W1h7Irauy9z1IJ9OmeUQ3n5nEDnWB6+I?=
 =?us-ascii?Q?ENruiWl6qfO+Wa/M46uD9WaQm7s9Qdr8ItD953p2+Nm2/zLuKq+b3ni6FJlY?=
 =?us-ascii?Q?YKOoMEEr5unK2OaKAaBaD07zNhmbi9TivUSvz0vLvjEtgkYFOcmclbVbpXqA?=
 =?us-ascii?Q?QZNqu1TOXbv+QBKPKTDn2PlTi/+fa/Ly6JAGuWRuKIZxNm7WRyPMyeSyBV1j?=
 =?us-ascii?Q?vbcqL2s7ix/nFF3pjW8l1nsAQJS4ixx1IIVkPBqg0ec73G2mhDxwu8JIZY71?=
 =?us-ascii?Q?o/ENgsWVchwaOCadC8AMEKZ0SHy/lg4YXXhpqyDGejC42izZSyYVl4iC5r5N?=
 =?us-ascii?Q?BSuO//6MH1ts9gJLAfYvvutZqAfLoGhhgE3BKcsgZtIXQ3wlLz4fEKvZYqH5?=
 =?us-ascii?Q?2H7TjozmKM0+zB5PhxPqKEpmmVPG1/VBnLAnWFhAVt3SR95kk8ufnPZ6W/pa?=
 =?us-ascii?Q?Nr/oqL62pRCjRUHBKFKuWduMI8CN9TTvRTA3XUWLt7dhb3mwrWmsO1TXFUX7?=
 =?us-ascii?Q?Vw55YpVQnO3X8vqCvokW4T5sm99AitExWtFe7iORTdHc6YnM5DthJ7PvKWqq?=
 =?us-ascii?Q?Seqrp8ymDkDK3s7oBdWxwAecxI7mwI/52NUgWmfDXvfpqTBDSr3Y+zjj18ob?=
 =?us-ascii?Q?JIVh1KdLaK0BrEPmYR9wMqh4aeoeG/cXOAKLsuJ4O5C82JQRFqvB2n+J0K+n?=
 =?us-ascii?Q?7UUwOi5EOi4Ylf4n3kgpq1vgfbMazrZbe4UxI5dXujXs+4/g6vIF+f07JrJF?=
 =?us-ascii?Q?Ykq0O1Tj+xeNulPTDizs/N5/IKzP4wzVdW9J+t6HPxhY6+Ub39/T1d9MVzI5?=
 =?us-ascii?Q?PKQRk9inZTFf4dU1wXa0xic30dqscT36ZVUuYUI7GOfCqoO6Sqr6XTu7sHCe?=
 =?us-ascii?Q?y5wSeyy6exUUHjrO03DbX0qF2k0vnIauKHxFF4rv/4BwlBsXq1Nz6SO4D/lm?=
 =?us-ascii?Q?aoOWyPDlVY0wz/990GM4kXuUo+EiiIwiK2dR+HcZtF4cuXtZCy8l/h4Lsy1e?=
 =?us-ascii?Q?+oB3b/mqTOfZijVZbKhqh6uKR3ru0nHgC6RAQEM/Ae5CNnpluMf2AtcWmWz9?=
 =?us-ascii?Q?Q17k+6IqDuGj8EsW0EfOjDw8hV40Gy7xApKUUbt8wNhiu955tezAFFi1DcYt?=
 =?us-ascii?Q?Gz1bnZPthEkgWQLUo2zTPCPyuA4yNOoFibzq2Fi5Kiw4INqyWYgZYfaywpfs?=
 =?us-ascii?Q?ROIFUVEOlRIdHXbmtu0/CkBjTxCwbADGDYHb0WrkaduF44SQh3fbNPfjqc8N?=
 =?us-ascii?Q?p99Njj6taH9pAWdQCMUhw9ORqpV+i9jkDkZmQ0BsgxSRkU0Ifn1R30pfIJXs?=
 =?us-ascii?Q?j3nqMXuhEQYl2ISxN75NYc0swIKs3L7+mqR6XLcfdv5Sj2WufjFkG3G2iG+N?=
 =?us-ascii?Q?FovX7u4aq8PKTVyhfPBb1bfJHePxl54rDifVsoJK3JB/aqHS9JvSdnbEDpAq?=
 =?us-ascii?Q?1AhOHfapocyIb8KVzbKzi3ou/TzNm9M=3D?=
X-Exchange-RoutingPolicyChecked:
	aVu+ZZV3Qv7FWzzm1Eo8M9WcgZVs+Ed6FF8xIXZkNxwD7+N7V2UBoMuPDulBCA81vrqGpI2OW+xbCzhiDvh3I+JYTXcd6XXmzQUAZ/mzl34VlmLduoeHlyBKvfkqF2KVctOvAh3C8H/NTzdqUbmBkuh3PlP91KLbnN0Fs83r8wueP+MFMbLMJMrUGFBU3VN/O7bD+SUd96Abi1jI+I8/RqqTF8NMn0REDdi8/UUZbfVGUQCHGtIAZggq5zjnOu3dXzdnat/YU5nYmvkOInN++wWgAUxvPEuCDi5s21zl2tbedIJtfJbuJFBUGlifmxDGe4eUVnBdKaYfcBBqfWrEhQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Yqux6j2vMnBU01KuV4l6Gf/jj0x1YFJTSmVhFvw4WkIPudbCdcz1L7lRwyTy4wD01dKPfgWn7slGSHEFRq94+6/2iSnxLq6R6JsqM9ltbi3sFroi25dw4htRGtF7kzjbMC9ELQk+zH0VRNT675VxK3g5MbwG2VPv3QuGucJudPaqjHDAWGS+eRsFJ7WKqhbR2UAMQvOsYEZLtEp9sLIJ2aAFC0d7KkdWJm/xcb1+t5TLs0ygJ/KvCOTZSkOganBzczbCDcHFETPF7mBWcVkU5gqSSsmDK4B8woTFBVmJnut1VfYvJJELGVk+GtdP7bLyJsT1Rt7Vg9u8bTapmbk/c8LsFDrYv5Cu6H3ahwnK8UwEzbBKkWpR0v7oQtNcdAkQ8FK05sAI1cs2UTbdCYSTfLi4gOlFhunCFWEIlTc9UlZV7NdTyftENln32Zr+NPAhNEvW3RmkdhKly/noYpuetp1vgxVjS+x3UOZMqvOR3QQTZeKGlMwm5U+bbjKY4AMjI6dIYH+e9CKOQe56+czoEDyYWrltrvWRyzi+ZaC6svOIJPEmGPJLx9OCnu+9aIBuZKmR/NTFki61AULociyaZ6r34qxDbQ6WO7GWL29yzjYQcPCVG5n/Gb8LAOBrHdQH
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 101acb7f-cc45-40f8-758b-08df5e384a68
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 01:26:37.0517
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 62nCaRHwj7OCoDW5Bwblgme+4e4vL7PZEy16gFK6W8RFKdA7cvCfhtjAepmTJhzq0UC2D/FloPQy+Z5pFFSR60U0J0cgcYVaObERgQXPNBM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR04MB8752

On Dec 17, 2026 / 23:54, Christoph Hellwig wrote:
> On Wed, Dec 16, 2026 at 01:55:55PM +0900, Shin'ichiro Kawasaki wrote:
> > I think the change below will make the suggested improvement [*]. I confirmed
> > that this change does not re-introduce the deadlock or the lockdep WARN that
> > this patch addresses.
> > 
> > Said that, I'm not sure if the change should be folded-in. It adds another
> > branch, and its performance gain does not look big enough: it is only for queue
> > connections. Unless experts recommend it, I would like to keep this patch in the
> > current form.
> 
> I'd prefer to take this change.  Queue establishment isn't exactly a a
> fast path, so we might as well get this 110% correct.

I see, I will fold-in the change and send out v5.
