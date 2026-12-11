Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021746;
	b=Pm6wQRq//zV91athdLscmVuFQSeodtBFbXqhpwpL5BPxg+pZoHngo8DC8w0SPppvXAuv
	 Xciboz4kD/66Yl5QCKRFfzhAn2mGFPRk33HGlRNcLWJoLl67Wr9kkPIIWArNypKH8JgEU
	 CKOwxEUytPReajkhkzIq5SdpVJjHCCrZsFbx7RHYO9Q6eZy3uQqOKHmd0nQfZxJjsYJCe
	 p5cSrHc/c1mGN4aV0UCZRqJ1ZsOpTO9HqBucVhQN9H7MjbFk20riRHE4xtRMUwB+x+zPi
	 GbgU1yhBqMYeRDKlKWokUSHw6B5semi8guvaAJzyHxmdbvk9Fnn/1vZwwdj0DDHFvjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021746;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9HpJZpcTIFFhnXiWs2K+XG1xiypQU/LoByGDTRCXQ44=;
	b=0lAEmaFEXBFqv2ciges2I0aQy3G3PIrQe79d5KDNrPrAuwzC13CQwqNB6b7v2WW+JBfo
	 sE+M4CzMJ9V+CSUc3RY6M5mXsjCcw7uMc3Duxk8204Dyma1Lvqs3iMH3TF8QLyJ0dUr9B
	 Yf+CbMeeiei7YOKWkFP2ewGeEAfhRgwlgf8KA6yX0tPWby9z4G7ghhi+b6JEYCxahYg86
	 xA4HNbSLXwTRfMWdH/bbi3/jIYG8h6cxZt9TPNVUARsmjS2Go2Hi7uJuYlvr0ZTm41mqz
	 7gbHmBp6OVUQV/EiLGs6jkP8uCjqvRSbLsZD36n4kcSodBG4ENu7BmSZjJLD84mTseg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AWIaSBfh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.23
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012023.outbound.protection.outlook.com [40.93.195.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5C0606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 20:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AWIaSBfh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BOczsVTDIbp83ZBSjJ5Ql4N6sUtwS+gNn7HFtNju8DjeTkMzxUfMuaCrKU5u359o1j1PzzKyQ+k8juTPGAgACSjV1RGxna14WT9noT/TP3Jt0WmncV2TkSH9/yWIMePDW3J/RQ2gkFKUYLfLAjVgIUncAAwEfFud4RhNQ3a+zR4MZ4+RpnU13RPA18WiLArsn+lZ9Vbh9iJLqP1CTdJCuASnqRigwY6cNFA1sl58ddRiH4uRBq3Ki1xVOFh5d0YrLzrEE7KARv2C30YBzUNbJd/XwjqLzhPPpfNmYUpX5cVBSixARh7XmDR9YQsaBNTH9dJmbMOTUdnz5fVXXdjYMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9HpJZpcTIFFhnXiWs2K+XG1xiypQU/LoByGDTRCXQ44=;
 b=PoRlsV5OQyC8zNQu44ksjgqPR/7k0FmXOW6T/t+O5sML2ipQy17aAeb2DFmSNLqu7guOlJh+J2K3VU9ZcEcgUknPnORJDc3DwvwpMIhTEBhoEuv6cWXb5V6+dIHFcmcb19syBhWVlWVi/EE37C8mss2RTpFc1Ml1pmjqbXl0PZqjleK6+yGnJaVumisT2LQ48gG7FiD0iJdJbvKDEPWvu+TzqORc6/anoglJLMJ+ep3eASzlgHXk+MoQhsgUnBQOcO6wH2+MTMgKGZQSBwrmv/AhZdIGmvtO3/3tHOtRnnHuNGijtNHSgDSnyrvkVK2wooKAwy9pjMoCnRdPpbV3nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9HpJZpcTIFFhnXiWs2K+XG1xiypQU/LoByGDTRCXQ44=;
 b=AWIaSBfhozNNDQJFmu4/bPtZdrKg99tgrdXKk75nW9Ck6NOtzSV3JgjtfEHDOsTC4w1uvaLCTWoQIZluxHCcvZxenKRtR3bHRar+WEEVeTP74wFqRzyGRSoBhBc2okbA6Ell9lewrl2XmVxmtVRgWZkhrp+EL7hlWb4Ys+lGj/Lr6dJAwehK76hjVp9z01bMcVML+eJBDN+CvZT4rycvm5QL0AC/geJHOertE0vUYF1mz/CnWBiItF/wILKOwnwaDWvgCkzog95oBqHEffqZy2jPMPbi8OfVduxc1tMHGd7NZli0pgvL4wMW4x5B+217hW8q8DzVXdlzZ1KeL6Ydgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MN2PR12MB4142.namprd12.prod.outlook.com
 (2603:10b6:208:1dd::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 20:41:10 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 20:41:10 +0000
Date: Fri, 11 Dec 2026 16:41:09 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH tsm v2 3/4] attestation: Move Intel TDX Guest tsm_report
 and mr driver
Message-ID: <20261211204109.GB3108195@nvidia.com>
References: <3-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
 <sashiko-outbox-259654@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259654@kernel.org>
X-ClientProxiedBy: YT4PR01CA0244.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::17) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MN2PR12MB4142:EE_
X-MS-Office365-Filtering-Correlation-Id: 76e73562-cda9-4236-c540-08df57c716dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261026121527099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|10067099003|11063799006|4143699003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	hoI5YWBhuclpSkK58DoJz5eXB3/2TYmIhZGcpnGYM4n8ZYrrV1aBcBOoVlBbQpHWR9HtlX5OMxyfqlAb4DUcfVf8y1rxWyt9uhicpdsERqEI+Q9CupEuzT+WbD5rXjzVENmxkM64bmQLtPhT0soeymOqa8pGJMAJD/irTsczQew/76T5l13YBDcP637/00FnXW4kv+IMrRr/BFU1Azb6G/l4kvzrpjKvS2AAun22l5yVxsshbM/wkOZ5dwwbb4Q7kqZ9bFk4lJEUKexVbJLy3atNie46W8jK7SidjisLR/KoaxRSwgBvhGI8UizCOYGkdLLx/5CnVhWWULde0T6EMtMIwyw7D8WfrDyFEkHaXh7bYr7QdfMCe6N7DqwfoEw1VsVXdiwjv6YcjnQ3yGyEu+vs4XwPn8i4yRTREBPlXQ+aHoLXTC6X4VFMMnYTH/GauQLI5v/qWPiZQWFdB+n0mNyXfThdWxCAQvRypPCMm+0pHtgjHg0oT0FjMnC8s8EqteHLSoxEfUkKVbtkBv13j4UrJQYc0s1c/N5Qwje5uexZ3PFH9gnxUYxv38HhGuq9ZRHIZEtfhX5pd4ypgXJDys+BQxWh7AH8W5ya2HS/kfzieMFWI0X32b2ijCSjpz/1rTi+kyJXMZzcj2NidnEj7G7zvCb665ST/7cD/n/G2yU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261026121527099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003)(11063799006)(4143699003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cqDRd2SEg+L5NKQ4jQ44X2BtiaRUCUbAyhNEyb4D1AQJXOiEpIGe1kTWb2nA?=
 =?us-ascii?Q?DiGPll5Qd6EfL/plLnHP4cAXcAjg5f3zmQj4HHl7MOLZB9G8hqk0daZ9bzBq?=
 =?us-ascii?Q?HL70e7kW9z+fb8AqbTxett3S/GJfCVKg5vq7wNzP4tGEoWrjDYay/Go62cog?=
 =?us-ascii?Q?zwFzWeoy91J+YZJpzdEzZ4j7l+0feaNjxyz5Z06pC8Sdu6LuRePSRQSpBBmP?=
 =?us-ascii?Q?bM1FDpQ2WzWCOCCKIwaaAkNjf8+r4conYvyNO48ZOH5YHqITGWwGkHQxe8VU?=
 =?us-ascii?Q?UFNY4ilwYFIDKRmqnHcuceXuc4NBgCVm/QJ0r0q+wJsm95hZq1iFZwKQ/PIz?=
 =?us-ascii?Q?t3VyCqCbEjYLGFvy/6NGFhEMWZIFikiTPTm/FvrYoUXpWpTrxlBuf5+Uw5fj?=
 =?us-ascii?Q?iFdk/Walw4Ui4eYEKdV9wf2YQSutnpitX0BV4JAXUwMJzh2134+IN7UMSgZX?=
 =?us-ascii?Q?ksl5kZVZWlMPJMwM2J14qb5Aa4H96YL4IaWr5punlcTLGoDbEzk1vjbFvlrS?=
 =?us-ascii?Q?BhtkEhYU8+7LxJfkWoJoBsDIJZc3F8KVvyv8TvfJCi/ktI47CrvsIkFQxxOE?=
 =?us-ascii?Q?AeI0MPkuR+iwNCfHGtolz5YTZkFf+4hqHXNBjxlOPCgvnr6Phbhic8g09HPs?=
 =?us-ascii?Q?MlXCmLQL1/9QGNc2VDQy7Pov6+qtRDmmhjxLS3E1lw7mVHXyJiUFp/CzW9Gq?=
 =?us-ascii?Q?d1O1yssD1OwEs5XA+4sDJMERedKQph5Qax8r0irV9zOv/z0Qj+Ont3Idc3NV?=
 =?us-ascii?Q?CY12zENDDkLMdnBCnbr9FBBCRAysNmBrNpm3x2rihhpTE0adyrbUetXe+F8a?=
 =?us-ascii?Q?ZZMDFHVMaM5Qh1AI1epu5HLatz2YzzBbc9N2NU6sby2DkqnNYuT86wsHrXH9?=
 =?us-ascii?Q?biutsFL2jBovh1gHrTFoc/hALX7e6VZ8makmZdTW1/N7DCMcYCcLmVoPvl5K?=
 =?us-ascii?Q?5ool2xiJQj46LwJVauEtFqyAX8NZyufIlATHMVRiWrdPqtdJ8j1zZ66Vbz9I?=
 =?us-ascii?Q?FetMpTzOluQTq3Z6qvgxb5U144xVUq2kg0VWxyWNzv3mH5KOf6cDUCkT4kMC?=
 =?us-ascii?Q?kKT3TzROpOMkaWRcpqfeDA1Bnt7e6KjAHEmEo43Wp9Blx0vxmBbUlY5c2VqA?=
 =?us-ascii?Q?VVtKKSsvuHOexDtirlr9KOi+1bBwXgJ3Q6XiWS4JMHbyA/fEuR2FAbplqXJP?=
 =?us-ascii?Q?EHzt3nvTgS/+VJEnE+XKPYN/kcMrC6dzBC1BsG04n07c0GgeVauJv0X1qGsn?=
 =?us-ascii?Q?Ilcb3VfVNWEIfftCXADLQJedSH0zvVrlHqJwYphRs4KdrpAl02hZHTEStPu8?=
 =?us-ascii?Q?4lFf5S3yJypTFGsJvLXw+ljeVhcchPnOHkObxUf3VvRwhCAhcZbgq6d5dbbj?=
 =?us-ascii?Q?64voLIq5cjuDb9ltaGkGc/nB1zjHgcQXBalPfr/LvdjfZ060ybGLsfO00bFD?=
 =?us-ascii?Q?zi0ghpwYRlfMmF21K0iQyJLydp/DjnI2VBYsGeozXehoVxNlYvgBudk9DQ0b?=
 =?us-ascii?Q?MNxfn6VVPf1aRA74v8aOoZZclPGHFHoaY6f6tSxCAF2izGjL4XzKR2bFKjqR?=
 =?us-ascii?Q?5ks4NTYqwkHJEsanviTP6TI4pD6C6I2UIev0liFoJuBcDYNin0HRgNWoUhCm?=
 =?us-ascii?Q?gewugCTupheAHR6yTEoNKWauVIOOu4PTAfZtrSMMVOtUU0vF5Hb/T2bAByIB?=
 =?us-ascii?Q?GwD9sU8rAQ33b71Jwl8M4AvgdPsrElBKAAjwayONSM2UZm+D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76e73562-cda9-4236-c540-08df57c716dd
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:41:10.7205
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EaQFrDacN426bpmv3yVUlnuVaB6iGB5biCJpmCl5C0NeXDH7tiTz+uHuuOx06/I5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4142

On Wed, Dec 09, 2026 at 08:42:33PM +0000, sashiko-bot@kernel.org wrote:

> > diff --git a/tools/testing/selftests/tdx/config b/tools/testing/selftests/tdx/config
> > index aa1edc829ab67..c5382d0cbcbad 100644
> > --- a/tools/testing/selftests/tdx/config
> > +++ b/tools/testing/selftests/tdx/config
> > @@ -1 +1 @@
> > -CONFIG_TDX_GUEST_DRIVER=y
> > +CONFIG_ATTESTATION_INTEL_TDX_GUEST=y
> 
> [Severity: Medium]
> Does tools/testing/selftests/tdx/config also need CONFIG_ATTESTATION=y?
> 
> drivers/attestation/Kconfig defines menuconfig ATTESTATION without a
> default y and gates drivers/attestation/intel/Kconfig on it.  When make
> kselftest-merge runs olddefconfig, CONFIG_ATTESTATION_INTEL_TDX_GUEST=y is
> silently dropped, leaving /dev/tdx_guest absent and failing tdx_guest_test.

Yeah, I missed this.

Jason
