Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670432;
	b=OO0v5Xu3l5WptlBWTIcRLhvruZbjHYwNeBrW0fMmKlbpwLqwCdmjr5bilYiOiEipnJj0
	 vkTpjCOOADmp+zlC7NNfNCM85hfSTugQ31j+LrnBgwek9w3YxlDSBn8qQvFJ7pH0KvCfi
	 5n3aHopDUyIUpH1xiGJGHyrmYh42I6uTghEYlNVwmoOje+42wG4/DD9CL6fe9b2JvDyaW
	 /WRP91E9f/0TzYIlCEabYM4RJzYKr2xQ5EY6J9yeURl1uLrl7tDedjq2kUHaWSBejA48u
	 slcRvGmZ9Nhg5M1Be9nzhFm3a/Xd99DxyY+90Cdfd8x8lvy+6V0q4I+HgRq9HdtlEDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670432;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=4W3EHvshkiA8/AzHdEMPZJKrsAU7tVdgnGlpXKJ/OQk=;
	b=uKnds9FpURU4llKebFGOIn2wabj4vGB9LO8uSLUR29JRH+2Ws+Hl1O97FeOyAyW0a07f
	 SDOYQmFTTa3JFeeh3EW3lZeYErAiy+VRH5Lnui+ntpywauC3Ir23IvHyCPBQbITWjr/KP
	 GkcLE2h/58evx85H9EkK9k43XE1hXfC1Uvs/ILWtYD8+6fI4uSxZzqDh33enldu8lz/vF
	 VkAjzV1pSmthg9w1yKB8r/ZHEEI8RDeoe/maQuTJ0ZWA5jx2vXJKD4i/nf9fX3rQp8dm5
	 CCR7WRutsJ22+MtVFn2SCKbOiJsb6IHs0klF/R0O/gfNBPOdeyhd7JLlMFHxsBZ4ukw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cxUcLjQw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.31
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013031.outbound.protection.outlook.com [40.93.196.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9535F606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9535F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cxUcLjQw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OxKsbQCP8SL+ESdt8sr5WermVnQ+YeIhZ4hJNWzBfkJ5A07YILZ/fPaFqdLFKx5dvVg2NCdgbsTm5LCrMSspk7jgwKxtCj+WZQo7NKtyDceMM3oWQoZLnyNaMA5WPQC42xWaCfSl4IMfWZ18PG03oYOrIBvyTd8JPAmtIi9pKgRi61zrE2p/c2RrtRXU/FraqrsJAzCVTrdW/avF0cEifgZHVhsXxnvhpkDNFr7NDg7HQW7VcM5G+EY86UsZQXaiXGgEN6jBL8URKIhpTjPFDo9TE/NPb7+F7JVzJLdP3nW2RLF9wHvZIUbn3Av7DENRq55KtszK//Yxxg0MliqwNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4W3EHvshkiA8/AzHdEMPZJKrsAU7tVdgnGlpXKJ/OQk=;
 b=dR6d0skUvS5Mm6U3bw4AYGyYrvACXGYl5/56tfnvEpSlW5Zzd5AaK4Ovwr1nGKqxi5KFzdCcvpF0hSN5YlOWu1RaLB7O6QLiPNYsPiSEXqhj4KYu52fhdBUWWKZ05Tv1HSY6vaMeagG8O9vtdTcqDAEd5KmYIIUpX9kPxLvWqolmNB693WVquweI6xhAB9v99upvwm+h7iOzhEx9CMT9FUSnT74vaOA+CKCsXSqBgWKEjHI/iAeuWCu7f7KGZTtxfuohXxbU5TK74lQue5QV2B216HmRdeF2OsU5bbzhKSBr2If9TisXtMFQ8cldQ5ubUKa5g5+aYAX3qTZ5+/wgtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4W3EHvshkiA8/AzHdEMPZJKrsAU7tVdgnGlpXKJ/OQk=;
 b=cxUcLjQwpVYdvfnuWG8c3VJ5PnbxylJxefYU19JOtVcNUJinBI/OHNfZLeXqslipTEZHSUMPcXznTtIiqG+fn4Ve5x2h24ndNiGrKCUJX8c6mVAuiRbmvSJjsuWLtdDFAAYOsSgnYvfT5EFZHei7LcHmzpuH6fBECUVg1/NHW4yIU54ZIxSy1JqKC0NG7Tr8kyl0XCOBbpPLxvrgvIghHPEzFhPZgoK/SrrM1V4EJH9h5uiiXncrhUp+TRlNMuBIJGhjiYwAIBnyJQr1SbABY/intaPi7efcKspFgFuIqSWC0DcI4dVgwqO8yn4hkMMeKmgW1HSYcojIhdY10DfTzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by BY5PR12MB4241.namprd12.prod.outlook.com (2603:10b6:a03:20c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 19:07:04 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:07:03 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD
 level
Date: Mon, 07 Dec 2026 14:07:00 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <94B71521-B127-431E-955A-3CD51670D29C@nvidia.com>
In-Reply-To: <sashiko-outbox-251076@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
 <sashiko-outbox-251076@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0796.namprd03.prod.outlook.com
 (2603:10b6:408:13f::21) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|BY5PR12MB4241:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d359f1f-b09a-4191-d4c8-08df54954737
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|10067099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	MBbijDs88rxpjqWtnBtimdarTT1Zsp8O5X/VM68guGCoyIlpNgrd6jJaGf0DFwttm0kcKhyAf/R6xJMAn6lUZAMW/8zVC670/xyUvYNkvc+X+dyT3SGav07IXSduPpWBE+0mksHfjU1zrokxiqq4841wrPNVCTmvREssR8Pk0ETH/bfnnZoKgKeesyCWr/wfgqquOryt+SHwt6n2uwiO5N2UK+8IMLDiD/mc7mapGewR153oKd0XBHqD8Vvo2oC2phXqWchFznUTnFBjjcMjzTQNAaBjsQRVCSe8nKpmkrdE2tEVQzCuyhF88/1nwTGfcZPCD2sC6sEJf6eebnqq3yOGPlMNWvUZ8XFgGx8f/WaFIisNLUEsPpYTQBAXas7r5A3IR/ju1sh901EpxNYcwSZFKcbidZLleLf9pPnwic95kFdFg6UhrLszVT8KO0nS0A2mbW1kp7knTjs715C5ibji2zWv0fu032lPwM/uAgmNN0DvpxL+gYVG8pux9eaNmWqnME6D2MrD/jhqujt6ef9GkR8uk17hfk2KA/y/H3yw5Ad2HQ1GrFOfnC4MPN3uJUUF5OvoCzwe6MmjumgiiwQHb6WfDl5Jr+vAW1JFDfyzmX/BU3p0GrQ+06DJ26bW3ITjqCAueCKKO+c6P035yrMEM/0bfc6+kMIKA6AL39w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TitHNWIvUnJUUjlLUW1rK3B4RFVYb0ZETWw0d2xsNXVRM2cxSENOSVcxUFkv?=
 =?utf-8?B?VmVBK2xCNzAwYUtFRVVXUHNEMFJqc2JCcHpwaFRSN211NW5ZWEpwMGFlQmVw?=
 =?utf-8?B?c2trMUg3c0wxNlMzNDZzYXl1aDdyQ3hlMGZPanNwdVNVd2dDM2EzUGdpQUp1?=
 =?utf-8?B?QUo3S2E4NTVKcWRXMzY2L1RSSnhBNE9jVW9sRXdxQ1RUa2JHRXJ3UzE0djZJ?=
 =?utf-8?B?NGxEcW1QT0pnamVPREdKSmhqR1dDcGEyWi9OWWs0Qnl3UEpkNER6aWdKYzdk?=
 =?utf-8?B?UmgzNTdnYjhrcm5OMFo5bTdTaGk1NmI5YVd2SWVlbUdpRlN4ek96TVJudTFR?=
 =?utf-8?B?RzkyNnZ5K0NFUm03cVJHaHVrUHhNRWxmQUFJc2xBeVh5L0gyRmxPazB1VWV2?=
 =?utf-8?B?UVBtaWx3WkM3V3o1cmtMZWF6dTlrU0ZTMHpGYU1lU2NHc3dTa0RVU3RobUdy?=
 =?utf-8?B?V2hxL0VzTVE2RUNtamhuZjdoMDU4YnFmVFBkRlBMZ3djMGt3RGNKek1WallD?=
 =?utf-8?B?SlNWWGJ3VCtFamh1Lzh2Sm04cW5aVHFXT0p0NlpMM1dQaHJocG9yZEl1VndO?=
 =?utf-8?B?WW5udmdRY084clZ6eStjMC9lVWs2azFFUFQ1ek5SMThUM0kzTENncm8zUkRP?=
 =?utf-8?B?K1lmM0hnc1I4ZVd4YzZ3ZUVwL0ZIOURiZE5BTXBWUjhka1FnalV2eTF0eGRP?=
 =?utf-8?B?L0h1TWs1amErVlBtL2RIT0V0ZmFjeHZoTC9RclFJUDk3Wm41UUV0SnZwczlN?=
 =?utf-8?B?SjN0T04xaTdQSTJPWDl6SzZNTUtuQ1p5RFNxNUR3QzN5YWxZSVFnYlFDdjNm?=
 =?utf-8?B?Q1dpc3M2aDU5WVozaEJtb1dLaGVXaHVoeUF1VEV6YUdBa3VwZjNidFI4UUsv?=
 =?utf-8?B?aEFWTGRSclVGUGpuY3NOQlp4TGtybmtKRFo3UGk1ejZPTU1WNXUyM2FYZTdX?=
 =?utf-8?B?cUlBVThlaE9GN0VmN2htQTQ5anhLT25zQmxMY1BieWRZTGlVaURwYzBXcEln?=
 =?utf-8?B?L2s0Um94WXphVytpU2ZjcUd1MGwvcElPNmpGSkUyVFNKSkIreW1kK1ZvckRH?=
 =?utf-8?B?aGpCSEh4VU13U3BTMmJ3czR0ZUc1NWl4ZjdlOEFaUXRuNzZYb2tLd0dtSC94?=
 =?utf-8?B?MGZqQk5Sck5RVlhCaDVaUjBGb2NoQlM0NkxHbXg3Q0tJUHE0ZUt5QUdwT1hs?=
 =?utf-8?B?TG5xWVB1TXBJU0p5eUFXK2Y1RHVweGNmcGRpQnJhNHNEMFozRVRYZWsrTlJr?=
 =?utf-8?B?enROdnJMcmtkQWpkbkFaMFdWWUU0Rll5U1pFR0lYQVJVZlpFc09LNmFyVlo3?=
 =?utf-8?B?U2IwRys5TFJmdlpvSHFPVFN5UDlUbjRaaEtoUEFVTlVCbDdCeXQ5WjF5aTdT?=
 =?utf-8?B?M0tlVklWdm1TTFBDUmFQaWsxc0tIeVF1ZlF6OFRtUklvbFpEU2RNVElPb2JU?=
 =?utf-8?B?NTJEdVd3RTZFSlZFakVSaEdxdWk3S2NVN2JLSmNlSFJ1UVRaKzNmZTVzTkFM?=
 =?utf-8?B?eEx3bHMzdDRsNVQzMVB1Z3VUWVYrMy9pM3c1eDY5ajNMdlg3UktURzU0Q0ps?=
 =?utf-8?B?WGdDbU0wMjJJSTViajdNR2ZXVEN2QzRtVGYyQW1mNXlkVDZyZEIxcWs5MVRB?=
 =?utf-8?B?ZHVmQldacjF0bzdKb0lBRFpKRTk3MzZzL2NkTVFWYzBQSDdNOFliRzM4TEdW?=
 =?utf-8?B?aGVZbkdBRXlITkpxNk5hQkxaWmJpU2ltR3BveDJmNFZjNzlSZXlIUU1xNTJM?=
 =?utf-8?B?UWZLd1k3WllwQ3Jkb2IzT1QvQm4yK2RKUGJZK0pTVEIyWFR1M1E4MU8vaERi?=
 =?utf-8?B?TExnQktyN0lvOXA4cnBiRSsrWG9yNVJpdnVTQm5heS9tck8yYk1DU1N1Qk9l?=
 =?utf-8?B?b3dHUFhTT2x2Wi82T0VQRHhmZmptaElOUjM3NFFjUWZnNHF1cGdwS1J5NUE0?=
 =?utf-8?B?eE9VTytGTkxGTjFEZXVLS2MycW5mY3dCVGFCd2FPN3FRRUErSkFRSXkxdTFi?=
 =?utf-8?B?U2R3L0lPV0JTcHp3SWFneGYyNDBCQk5nenNZZ1V4cTByQjNUMEdsRGpFaHAz?=
 =?utf-8?B?V1VmU2N1YWtWaUF5QWkzY3N5emQvTENJWTdzWk1tNFE2YTY0S294eUY5dkFy?=
 =?utf-8?B?MVVuYTRvSmFPZzdvYnpxcXhLM2FWeHd0WWpQbHNPdmhMSFZiWjlNbG9zOTVF?=
 =?utf-8?B?RTdTekNjOVJ0SkVXQzdrTCttNEs0V0QrRk0vSzV3ZDlWWDMxREp0OFVlQnhE?=
 =?utf-8?B?WDZlOEU4RjcvR1VvblhTTEFYakUwcnpWQVZkczVRSWc5NUpycmVid3k4bmhm?=
 =?utf-8?Q?UQNxROC73FUfvfxmfE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d359f1f-b09a-4191-d4c8-08df54954737
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:07:03.2744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s4q41gwo6MYSrVT0bso//QOsnRzY4QIqkRVUOuSKNMBx9vCkrcypRGhuRXjvpZl7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4241

On 4 Dec 2026, at 23:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm/rmap: 32-bit MIPS GUP-fast still follows invalidated THP
>   PMDs on discard
> - [High] mm/rmap: lazyfree THP PMD discard skips flush_cache_range()
> --
>
> commit 479154fc094b2551853b0d7d30d7d879d05e867b
> Author: Zi Yan <ziy@nvidia.com>
>
> mm/rmap: re-enable discarding lazyfree THPs at PMD level
>
> This commit re-enables PMD-level discarding of lazyfree THPs in
> try_to_unmap_one() via unmap_huge_pmd_locked(), and calls
> update_hiwater_rss() before lowering RSS.
>
>> diff --git a/mm/rmap.c b/mm/rmap.c
>> index f0c17d2e04847..32acae9efc313 100644
>> --- a/mm/rmap.c
>> +++ b/mm/rmap.c
>> @@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio,=
 struct vm_area_struct *vma,
>>  		}
>>
>>  		if (!pvmw.pte) {
>> +			if (folio_test_lazyfree(folio)) {
>> +				/* Update high watermark before we lower rss */
>> +				update_hiwater_rss(mm);
>> +				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
>> +					goto walk_done;
>
> [Severity: High]
> Can 32-bit MIPS GUP-fast still follow the invalidated PMD during
> unmap_huge_pmd_locked()?
>
> __discard_anon_folio_pmd_locked() keeps the invalidated PMD in place
> across the folio_ref_count() check until pmdp_huge_get_and_clear(),
> relying on GUP-fast to back off.  On 32-bit MIPS with THP enabled,
> pmd_mkinvalid() clears _PAGE_PRESENT, but pmd_present() ignores it:
>
> arch/mips/include/asm/pgtable-32.h:pmd_present() {
> 	return pmd_val(pmd) !=3D (unsigned long) invalid_pte_table;
> }
>
> Because MIPS uses the generic pmd_access_permitted() and has no
> pmd_protnone(), gup_fast_pmd_leaf() still accepts the invalidated PMD:
>
> CPU0 (reclaim)                     CPU1 (GUP-fast on 32-bit MIPS)
> __discard_anon_folio_pmd_locked()
>   pmdp_invalidate()
>   smp_mb()
>   folio_ref_count() =3D=3D mapcount+1
>                                    gup_fast_pmd_leaf()
>                                      pmd_access_permitted() -> true
>                                      try_grab_folio_fast()  <-- grabs fol=
io
>                                      pmd_val(orig) =3D=3D *pmdp -> true
>   pmdp_huge_get_and_clear()
>   folio_remove_rmap_pmd()
>
> Reclaim then discards and unmaps the THP while GUP-fast holds a live
> reference or DMA write pin on the detached folio.  Later faults allocate
> a fresh zero page while the GUP-fast caller reads or writes the old folio=
.
>
> Checking _PAGE_PRESENT for _PAGE_HUGE entries in 32-bit MIPS
> pmd_present(), matching arch/mips/include/asm/pgtable-64.h, would close
> this race.

32-bit MIPS cannot build with THP, so the issue does not apply here.

>
> [Severity: High]
> Does this path skip flush_cache_range() before unmapping the huge PMD?
>
> Unlike the PTE path in try_to_unmap_one() and other PMD unmap paths such
> as set_pmd_migration_entry(), __discard_anon_folio_pmd_locked() calls
> pmdp_invalidate() and pmdp_huge_get_and_clear() without calling
> flush_cache_range(vma, addr, addr + HPAGE_PMD_SIZE) first.
>
> A MAP_DROPPABLE THP can be discarded while dirty without madvise(MADV_FRE=
E)
> ever flushing it.  On MIPS R4K with cpu_has_dc_aliases, flush_tlb_range()
> assumes flush_cache_range() already flushed aliasing VIPT dcache lines, s=
o
> delayed writeback after folio reuse can corrupt reallocated pages.
>
> Executable mappings on MIPS and 32-bit ARM LPAE and user register windows
> on SPARC64 also rely on flush_cache_range().  Calling flush_cache_range()
> before pmdp_invalidate() in __discard_anon_folio_pmd_locked() would match
> set_pmd_migration_entry().

Will add flush_cache_range() in the next version. flush_cache_range()
was missing since the beginning and the scenario, mentioned in the
above, is pretty narrow.


>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma=
_uaf_fix-v2-0-3d4c746e8839@nvidia.com?part=3D8


Best Regards,
Yan, Zi
