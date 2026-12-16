Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431326;
	b=O4/H2hKSWKxrL14Dm9TvNI/dvKn+p6wkbi37QeVIGu+h6pG+VGeHc4XqbpMzqKbvR1zP
	 N1ZEC7OThJp4yl18BCOURHmP6viH4l2vLvzbg+FjOvlcGJ6ViRO27El/AwAI8NFOLJWye
	 ony9BrXXWg22mRX+1FP2ZoeG3nNmw+RlkgoJzbAF9dp3RudRcfPZoNN0waMV0Rp4JclGR
	 Cjxi/UGU0mxKFFtfHLFCU7otChv75rPJe6U0MmGrLf98fq97yqnoAwP9JkM7/rX5P2tpf
	 /U1uxBAxG2Ujsm55YciDkdI5q3y+7EWNUqt1N90WC3Cp2DqZoa//p6MAFjWRWU7WrDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431326;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lYakPyVVeL0E3rOc4Jp61w8efiQGulkIErhyFbA01mg=;
	b=qvUP9MrP2Sfh/pTxr6i69FQPFMHWyIAF2gIlNSHSVRPBuAy1kxC7lJfe25yUqUZgwIcV
	 IaWcRd9NBprowSzYaFgBSjTENO6trddB3ZNmy+dtsbHxXsNnuQtcb3B+rcYH0fmr3Rjx1
	 knZNO5IMqM/YZGADyMCw7NKLSkFjfJ+SrdIfXIwgWBQGetShUVsEa77PaljXD9v1xpLok
	 McJb2J+X+0K5yEnQX6AkZx9T9LJn7iwMzWL3+UH/+DRp5O6i10X9rIVlHSOycffVf1Mz4
	 +yVzGe5haLZxeRHjG/wMInAlTizYdmWEB3fMTu3lxSCD3zH7ZhMYx66hwbddqeOJQeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DR0FRJd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.39
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012039.outbound.protection.outlook.com [52.101.53.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AC8606A329
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AC8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DR0FRJd+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aJfGgXGK3H4KaiC3zOume43XkBKh2I4K2MMMZGXJX4dG1CwR3Qw9ZL9msfDzxE0tcPW519sdNJPpMzH0tqOb5bgVnD2nAHUhdvgZRYubTDgxXMcaHqOqxzARcYZ3A26rTWlQXud1Dd3JwtDMcJ0vEY4G1uL6DfqUn0Q/BIEwCcuvLVwfGwt5sV+seSQ88dzpeAt64Os+klCoMR1yj7C2/W0sOZOjL50kiWkcb6kBFmJBR6nxyYdZ7r8unJRQj8tIykWmg0cbcEEzDGuUHXmtn40oea2/5WbFTDQutXTgdeo76iG/TgTYWlL0J+3ZStVSeqBEJmSTCkxZqIblhu0MVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lYakPyVVeL0E3rOc4Jp61w8efiQGulkIErhyFbA01mg=;
 b=xX2lVgvLfZQUIKG3G+eo0LpTedFR7DAD8e8hVBo8wbTlsi5P3+8uymCYYtMxa7SJ//q4KmHsmxo0j53wEMRC3qvv7ycaQp6K3VKlKr9sVnX1iywunn14EFGd80UNpRzYqadw7nsxFuhJzd1l4W03LeZVF+mlQvo8OKRk3Zq04ngNqDEu4RoBTnpZkdalC+lKMsz7k+U1ivHLKlUX7ETwA4BA2IYVhh54IJCTJar2BBx8f2QK4e/2kcwXHBmE+z9JHo3PV/5tDHQj764brGf4AudU1Ae/CobxoJY99zGVqp46kKqwRCpFi1O/OJtwqWpiBZ7R0MgFoOCuc7+GNHtVzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lYakPyVVeL0E3rOc4Jp61w8efiQGulkIErhyFbA01mg=;
 b=DR0FRJd+3LSRmKi1RJJBtecuyFccp7s5I99W9+vN99KoE7uu7KGcQ9JpzL0Aa1BGwd0XwwNecCWO+KQpy06r8UaG0HZEoufJ+Y+MKtIL/QfaOSW0/jZGXcSllIBZdEIt6qV47Qhl/WDljlV1sGKg6ZSF+iV6kG2DLzFZn4v0nwnIlXXC4FzbsJl2Z0gglg/A/KvuHc/Tx0iaXopC/MGMiYbX4QFIpRjS5JvDSHcPdfYkVMxGcZz+RuJf8e1+hJfDJIKtZs8TQXcIikMvYJu+m8YJaHsXQeLQtwr8jiimjwMTTGNk6xgtjUPVsvd6NgiQW461kgQ5QJ1tb82OJhcJwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by SAVPR12MB999122.namprd12.prod.outlook.com (2603:10b6:806:4e7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 14:28:42 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 14:28:42 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org
Subject: Re: mtd: mtdpstore: dumps corrupted or lost when zones are reused
Date: Wed, 16 Dec 2026 15:28:37 +0100
Message-ID: <20261216142836.712601-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-273072@kernel.org>
References: <20261216131424.3587061-2-aambrozewicz@nvidia.com> <sashiko-outbox-273072@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::20) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|SAVPR12MB999122:EE_
X-MS-Office365-Filtering-Correlation-Id: 405927c5-c741-4d9d-55bc-08df5b80e20a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	87ORZc4lyuphQdqk5YPPUfzWImHPwKgqeKjsAUgmQ2EqjS1d/h8+FalUNCPdq8wR3X3y0jMyh9PL4vlSVRT76v5bBAkjngsBHV6qh2GQ7UmM0FRt8tJO88YzGJe/ElEt4KlP/aizNcnI5c7KLp4WDjKZDeiJJq18EQUZoIvZ8Y81TP9MFSLtE1eutOsRfhIFs1N0bcoeE8d8NfuQRr52KV9Fg5fur5VdHvwXoc1DHL7HwA03/QzjH4z4FJLmS2o7a9EcEecJPbJKQXAyHPW5hlYue+X6GWMwzwrGLzorNC3Im6Z4NQM27tId1Nu9x85yaSMwZWZdET6KsGevEbNYDH+pF+muU5K2+5oZEr7af+oNne+mj5ubaDRRHDZ0P1pAhePMy7EIBpYKzxW7KEZZBPwGdmXtTN26NfgnZCuaNUuzJRVrdRpRDgKs5PP2ucYDy4v5DN3wfXeu1i7cnSyiZAYo8MTEHfCrRqhh6c0S1F61HHa8w/5AOf9myyjortNSfF6LujFdfIOxHAYS9P4ytvrjnOeN9K1o7Q+KiUbngPWqgoGIrvxmDqM6W4JQ9V6p64uDV44dx+X+uU4Vj8BI0Qn/GCI2wEOfA1sDn8zrKtl+tjd4drz3tm+/HiKUEuwGBZ5PitRE7rOJ29Cpi5lDDOaguFyUM5FVfe+ZJGw0NkY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+I/uLQLszFq27JFIYwg9Wtk0w0ZpgP8Y5jvEBjiPh1Vi6nPrAUzhNB2t4Wn0?=
 =?us-ascii?Q?N6JlxwzCKDjBq31Oj7Ot7Jjmkw9SJhR3bZcu4wsMld2b7vLv7EzhwnIlF/AW?=
 =?us-ascii?Q?W8J2ewZZm02Vr14IxWJe0ObO8XgdM9r1cYpaA4a2rIKpyFHBp2WL638MBJzY?=
 =?us-ascii?Q?rzebugSMqBa2PLAJN11mlK97LT7OdtKlC2aTm7FJkxJzOp8KRFQfadfFaZsU?=
 =?us-ascii?Q?H5VPA7H9ZCxNm10Wdw6v/rA2k6c3jDsJ2tkfpw/dcAH9QMVEwpQARB0kuhiB?=
 =?us-ascii?Q?UyuoFiugGxm5qVYjULnw0XWPV0Dr+NGRA7cNSCrDTu+bYqnbTzGNyp2cfmzo?=
 =?us-ascii?Q?dPqJX8MBDe9dr4IzDDBRjLEVlMe5W4oRS6V3LPOyGqA/H2y9qbnVhv1lpSva?=
 =?us-ascii?Q?pXy+ju7YXBj0yx2nTTu0RGX2b1AEQStmLqvUXiT/+l5fQPmL0rZO9gmb3ReY?=
 =?us-ascii?Q?gpzwHlSI6xaQNkE8Vr/qGy5iFnjkakpH4CqY8lE1NxmhbfjgZWA0fQIYZGRq?=
 =?us-ascii?Q?87R/Xg1+RieNeCDt6CjfwOdlQXVyoPmNHK+wQi/aJ9Gp9lvUeieXcgYL6HRY?=
 =?us-ascii?Q?6OKcUryvJaLsUWbOxi8+Yu/P5whsvCqENAc4JJf3hINslNrfyfx8xysIrlWL?=
 =?us-ascii?Q?5RHQaxBn/j9TwYWMuBK+r5qcC34214jtt1lsPCBFIDHduRVJeIPcrcI4UgYi?=
 =?us-ascii?Q?xJ2s0BPJxLKQDA7iFYO4bAqnl6sFg7b46ZcqEoAHgKhMaMSl+WIntJ5Ak3OU?=
 =?us-ascii?Q?gnrlEMjms9bscqkTR/ZRAtaOypBR8nnZKLVfg/rEluALLSBjekH1f/RheSqF?=
 =?us-ascii?Q?s4wmCfn9RwfiyHPcx+3zv7sPlznxVQULPEojT4oSfmEcx9VOFnr8YyZPtl3O?=
 =?us-ascii?Q?8lV87bDDoZq/Hg5DRFWdjiprY4he4cBeLRj0swQj1czefZjTNUwLmd64BT8H?=
 =?us-ascii?Q?rcbpZf/7VMnnfpVs4U9gF7RsEDJPfPtb/Um/lS4oy4vyskrFIYUYeYr6+t/T?=
 =?us-ascii?Q?0DZfPdROrgOpGOkJ1gcQtDVOBsxEaaT9OoR2JmdZUhAMI6UOoaBfmeGN0kWp?=
 =?us-ascii?Q?Z/sylPQ1KsxU6sNnElW/3/Tcp1K6xAju5MJpgEp318oJHlADNV9zO51vFPQ5?=
 =?us-ascii?Q?MfRSxz5yoYSPBMUp6zOGkamW9jDyjl1u6ljrpZRe65Cxl02f+Y9D0DocOZPe?=
 =?us-ascii?Q?txoGdlnNxHPHIBCWrtkHW5hwCAuAxPXmhR9OhU5qRW3+PEONWY4aE7wJUqnn?=
 =?us-ascii?Q?mJbOfCL6IfFYBpuMEiihAXz9Q7c2ad54Um+H/9D+tht1+kB8wapCBLsXxdJY?=
 =?us-ascii?Q?XGqOXwB3576HH7lVvY613b8oB4nwGKUqtNBD0dB3AovcVizVLn25STxD103M?=
 =?us-ascii?Q?gyfLRhiJZ4wghAN8T67j9MOAIJvYd0xhbHs4yL18bXAAIJ2sbCQPY4heKxat?=
 =?us-ascii?Q?ISApeDtHMi5x/bBTCfRt0ydG32yvPbBK7pK8fLj92J0UiSPALMjpspAZqxoW?=
 =?us-ascii?Q?neJKE233ykPNPNEi+0kQPsBx/SAdUoF/ihhh5+fg8WLNlXewHExyviTNhfVq?=
 =?us-ascii?Q?U3Vfzjq255sXEy46Ws3Igdpn2RKZ0uHmZowmjQ/r64sQPbpWJ2zm+olp+gl6?=
 =?us-ascii?Q?PdBuPKuD9bLv4L3BfW6PJdAd9KKMilq7I6eCHb1WNYR1EkxuRg94lq/6b4lP?=
 =?us-ascii?Q?vtpQaKtCwc/SBYJSGPBd4/z4stlBOhHPpn/TBX+otKEAAdJuGlNINGeLNv5m?=
 =?us-ascii?Q?V1KR2/3Upg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 405927c5-c741-4d9d-55bc-08df5b80e20a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:28:41.9146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OnQOkqjC5M6OspZbreOTv9H8CqVuSM2I5o03i116o8HKL5e0qNgHD2LMp+TxaBXhRlJGxDeZwJmcU4L2zfAcEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999122

On Wed, Dec 16, 2026 at 01:33:43PM +0000, sashiko-bot@kernel.org wrote:
> - [High] mtd: mtdpstore: missing mandatory Signed-off-by trailer
> - [Low] mtd: mtdpstore: missing Fixes trailer for commit 78c08247b9d3

Thanks for the review. The mail is a bug report and the diff a draft,
so neither tag is there. Line numbers below are at v7.4-rc6.

> - [High] mtd: mtdpstore: mtdpstore_security() erases just-written and
>   unread dumps

Real. Item 6 shows both; the second also happens without the draft,
on full healthy NAND. Whether to reclaim, which block and when are
the choices left open in item 6 and after item 7.

> - [High] mtd: mtdpstore: mtdpstore_erase() breaks writesize < 4 flash
>   unlinking

Real, on every such device, NOR included, not only those item 7 names.
The cause predates the draft: mtdpstore_is_empty() then checks no bytes
(mtdpstore.c:132), so recovered zones are never marked used, and on NOR
a later dump is written over one without an erase (from the code, not
run).

> - [High] mtd: mtdpstore: sleeping mtd_block_isbad() in security scan
>   under raw lock
> - [Medium] mtd: mtdpstore: mtdpstore_security() treats isbad errors as
>   bad blocks
> - [Medium] mtd: mtdpstore: uncached mtdpstore_block_isbad() in
>   mtdpstore_security()

Real for the draft; item 7 names the first two. Without the draft,
mtdpstore_write() reaches mtd_block_isbad() and mtd_write() under
buf_lock too (mtdpstore.c:281, 289; fs/pstore/platform.c:303).

> - [Medium] mtd: mtdpstore: mtdpstore_block_clear_removed() miscomputes
>   zone range
> - [Medium] mtd: mtdpstore: TOCTOU races between mtdpstore_erase() and
>   concurrent writes

Both predate the draft (mtdpstore.c:84, 111, 153, 169 and 217-226;
pstore_unlink() and pstore_dump() share no lock). With the draft, the
missed zone stays unwritable.

> - [Medium] mtd: mtdpstore: mtdpstore_flush_removed_do() leaves stale
>   rmmap bits

Real for the draft.

Adrian
