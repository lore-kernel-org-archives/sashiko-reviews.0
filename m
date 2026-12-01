Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796094958;
	b=WxPcKPwaxj9rxXka/WkurjaHJ39Jzyyy/k0nvc0GfIaMIpEHIceoe1RrCn8gulDsRkw4
	 aK2QP9jlmzKnrhyrPv1gf2oi0X1BOaEMuVJQrrbujgV5rl/uBl8Kn0zYae9+tLNhOO9gU
	 OiPUAWirq81xzJ8GyVbJ3961wb+ZagLpXQOghBki0VFB3dTNfYbT+hVbPTk/i1MunWzMP
	 7jlqWHOlel+EcXXD6YfQidMCP3t4iGj/UaA7gilumjA5XZDmX6BD2ABSDeb/JCTkLrCEd
	 13OPFarXfHvr2drO3XYZzQr2LwBcowbMz1l5hs5rpN+3Vz/yiKvQLen6d4ZVvDquhCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094958;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=adBbOm0R6ZmDzKpiqpWA+zAcPWhTsb7PJuLcgMXuEaU=;
	b=4LmyTZcZB1mErlcmfkTs2wT2VJ0jIrO72RqkWwlmN/h4716CemlYzQsPQHCPtAdu8uwF
	 bhZAfK68nScv4wjtpAFGiSbQTPN3koTADoWD3NUiz1Ma2b6HU/OpWSEpZTOP1tT6/o+kh
	 X4SWOSjsvErCevC8Q0/mg4jSfqeVv6p20DGusCetlbyDXVPYC5FqGWh0jlJx1GVKFMHq+
	 KP6n57DIvYIkSpspnE9ngu1pXMoONL9Gd4Q0iBw7IcWJZOm2pWuVyiWiICEElU5uoK1On
	 3Lh5JJ8S5L2DGQi+3dtRacJVzTVdVxwiQD46i3+UtA3QAw32BuNgyZTkjAqBFFDByIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=zqU8ne0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.131
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023131.outbound.protection.outlook.com [52.101.127.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE98606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 03:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=zqU8ne0H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QpYunmMtyITofL/LIaXWGZgILqtbaXtyAI4wgDcWxnfUqBnDw19PkbSsUWRNuDhHv7ldRld6/+ifhTDrXGP51q6lmmXFyBuoPae5SLDKhW/tPRWgaYDXTgropzykIGtgpfBPT1438feH0JXtDYRt9LNEUfL3WaO3/SYn7SPyoBIAteSNmkTuJE7I6S+nlHMveUbu4V5oMUJBUTkkp5sK1jIwJ1br7mxCATu5BTc1sMOG+vzNbAma5er0kEwWztHd7vdUxgb7B8RpSApJnSZPA7W7LsUSt78ZsumcZR6xxiifKIo2B8BDYfdjOClr1itC0Rtjgd+lOAi01fDhzvyVow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=adBbOm0R6ZmDzKpiqpWA+zAcPWhTsb7PJuLcgMXuEaU=;
 b=gPunqO+aIaMQm+sWxqQs6HmINJ1jU/tKfSohww4XSVglSIGA1WZBytz0VoX4pFLE7QmHSDfhM54TmE8iwOZKQ8ToUe0CIGQIWjZ8gQ9RCshDJ60+Rn+iSlGLoOhDUPJsMlJma6F3WYawcDHtTfUYM3Gia/iTvgIkYVIUxQHnFWdFo30h90KMAdY66UVlreJG8Nma8kfVnLvGOnfDxP28jhGZAd7sp3xL0EoR8kc5ZGKuXpDi3r+Z5XSaWDevJ5L+gY9ZOjEdaCT/Rbjg9Csx/qkVrWCZPjGcILcnGfcz2pD91ec/NWEkPxgXOwSFdEUTT0RaJY9yMdQs9B82YN0hag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=adBbOm0R6ZmDzKpiqpWA+zAcPWhTsb7PJuLcgMXuEaU=;
 b=zqU8ne0Hdo8IZV8nt9HMH3rSxvGbrJQZUaDFx9M/6CD4Gd17OF0Vl/OzVp1F74bjto7T/4Mi575orBlFDtnd0m87gofdR/b4EnvrRN+Mia1lxiJ31bn1FZt8hEGRZIuDa4MmVsEqz1tpFciLRy9sbEreJvy+lID3RyOLTzK8rh7ydHpEKrp1iID1uBjhG08pB7syGzs9Wkwko3ROeBqn8hmxO/lVTjFfVHDkX6GxBbPgdA1mDGcDcaEnUEVe71+VIOAsjyOy+H96VqqV3kcQ1WY3UEc7r84h2hO0hBJloImv3emHiBtpA+R0+AuLate+ojR9cW8cTAWzoyqd7GLO5g==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by OSNPR03MB9539.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 03:15:53 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:15:53 +0000
Message-ID: <0ca7f8db-1c03-4559-b6a2-bcfc11cd0fe8@amlogic.com>
Date: Tue, 1 Dec 2026 11:15:48 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org> <aw18Za1zi5XLNV4r@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw18Za1zi5XLNV4r@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR06CA0233.apcprd06.prod.outlook.com
 (2603:1096:4:c8::10) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|OSNPR03MB9539:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c1261a0-d4bb-416d-9b53-6a222abfa4ed
request-id: 09648cb5-8e59-47fe-838e-08df4f596868
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|56012099006|10067099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	nKLqQisBdltXbSC5KAjoIi+N+hqpUpMi6b6KsK5N5o8lUasYAfwln6a6/GHEcsiywHMo8fONjUnsESx51Ol82P8c+OdecGkcy3llKY4DV3QwxSxrTKGyYXP3xy8EN13JigUGWFkFY8Tv/aYZ/chRDAzesMuMEYGXegN3H96Q9AXUg77rtiDwdmHbGtsP5US9Ehx4b+3RANOp58rlztMcNb4LILVTrfZoeW9Lynnv37NrNmXwzTe9m8FYFJqIeViEtr0PIEkAah8vmEvjgIP705/5JA3vUYqEcD7YYujMNXvUw7VrwXnl+IS7Y+Iz/HKVAaQ3HgFpFnXMUtUhoVc3GssHg2jFIEQiDIWQLIXBTBcsrmZR/zRyV1bOHyWL/9RSCyhF8XOB7IRcF0yIecR5WE6oq73wUg9wWZEAsxuwDQrxhAqXtPCEbUHqG2J2A05X2P8mm6WkmS9ptljWWifaTP5h2uYsCj1Ul2CWlLGRDol3zo/7P/aObK92GMst7G1KyToWLzi6PrfTyQ+I18xaBBfrttZ3QJLa8u0czAdAROOWgJQvCq5DSWhR2FxeasqvpyvKUQDK7zRcAf8GtK7LYVM4S6fAkZv92UvBmQ9DTaM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R2FjcTQveWROc0dHM2dXUVZkNkVlcHY4VDVJN3h3Y1YzZ05rL3UyVkpKSEI5?=
 =?utf-8?B?SktrNjVtV3lwOWpWSlBUUmh1dTdCdGpuZ0huRE9rczM4QTBCRjNzbFJJSGNu?=
 =?utf-8?B?cXhVREMyRUdaTWUreDVLZkJ4M01xV1dDdjRzb2dVRUhOOUtQWVZObGZremlT?=
 =?utf-8?B?WVJLOEprc01CYzhsR0s2YnVqSVYzZ2MwaUQwV29tTTlMdG1iYXdUSVFrKzBY?=
 =?utf-8?B?emo4NWFuWDYybEw2Z24vdGpWVW4vUVJ2SGpQWE8wRkhxd01RZ0p4TVhUUXdO?=
 =?utf-8?B?dSsrM1RVblhaenpLcE95NTJERS9IOUduanlnRU9Pck1tcG9SNkRuWmNrVk9q?=
 =?utf-8?B?amYxbmpDQUZ3VCtmczdsT0JEUXF0SDUrMi9QM1ZBYzdWMm9KeUVqT2VZZkly?=
 =?utf-8?B?RFVaVGlnc3JuS1VuVGNFenBhRSt6NXVFTE1tTlZsb0VlNFl0V3ZUZnl3Z3pS?=
 =?utf-8?B?ZjZPZUdmQ3VDcmZPNU1XTXpSaFRpNDlCOHI4TzhkQWxuRnlqNkhzS3NqOVJF?=
 =?utf-8?B?ZE5xU0dDM2ZXUW41cHk1ZUkvTEl6d3EzcVkxbGJnZnlDb0o1RTlXU1MxQ1hK?=
 =?utf-8?B?NVdUVEhOVU1NUmNnUWUzTlF6UG8vZHFBQW1IV0ZkM1ZUd203aHdOZFUwUnpJ?=
 =?utf-8?B?VjdnSUtodmxGTk55OVpOanY2cjVvNXB3TDhjWEFSWUdiMVdtWjVsbDdvVi9C?=
 =?utf-8?B?VTFFTWFGcUZuT1NGS1hmZVl0ank1S0liVHdNMDRQeURaYmc4bnVIUU42eE1G?=
 =?utf-8?B?TEVHWWloRGg3RHE4VklOVURoSngzSnJIUHkrZnF5cm50RXRRL050enpXRHhv?=
 =?utf-8?B?aU44WVVGY2JXWGJZUU9oLzhuS0RJUFRDbGlZUVIrUXBhbG1ramIzS1ZTR1Zq?=
 =?utf-8?B?ZTNUSzlyRk41eTdCZ25Cb0RjelI2alp1dVB2NFhRSXd5N1N0RHJRZWhzOFBr?=
 =?utf-8?B?elQwTDhMWUI0bHJ4OVkvZjliU29EYjZlNzBPaGdlM2VVM2ZKZlVOd3RRYVE1?=
 =?utf-8?B?UXovaGF3TGNvQkIzQTE3VWZwS3U0NW4va0dWenY4WVJXQXYyVG4zWklyTmY0?=
 =?utf-8?B?MXdqUEZoZUx1bkpmNlpVMmlNMEFzWmFFT0RUUUFFWWNoNnNYYjA3OHZRV3U0?=
 =?utf-8?B?NTJGUlJJUk15QlNlZk92UXZuUldPbElmeURBcHBIYkRFOHhnd2pnejcvOFND?=
 =?utf-8?B?Y09CTUhKM1hQcElSZUpHaExnSzdlUjBvWHF1cGp3K1lOZXEvZThZM29EY2hl?=
 =?utf-8?B?ZUxrUVVZYWxJOGNqU2tFZ0lCWG5mbEZwSTBRdGdnaVpmcUgxOXhLay9TdzdD?=
 =?utf-8?B?UEFpWkM2SFlhbjZMS0h0bmlLNjkzWE16SVkrRDhYYkExdXJsaUNoQ1VKL24z?=
 =?utf-8?B?L3Y1UWVkMndZNUhwaFV2a0FFYTNKK3R3VDVyWCtCUy9CTkw4clNpUUJLeDdo?=
 =?utf-8?B?S01jc0RvVXgvSWI0ZE05elB4Nzg5V3VMWnVRR09Nbk43RGRwcjNEeWk2TDJz?=
 =?utf-8?B?aDNweVpOZ2xaN2NZSENRWnNOY3I2NTFvM0VhbmVGL3lMK0dGNFo0WktoYnVB?=
 =?utf-8?B?RTF6dmx3c0dxK2pGOS9Ec3F6WTFCb3hYZmFqOFhzRmVxZ3pPZDlESUh0b1Bh?=
 =?utf-8?B?UHNEUjhySkVUODMwQzNHUVAxWWV5YlNiSmk0cCs0UjdXRS9vMlJuYVNwbTF2?=
 =?utf-8?B?T1BhUG5YVVlwN2ljcURMaDRMeXVMNzNDck5ET1orSWdhNnFQcXNEN2xwNXc4?=
 =?utf-8?B?ZFZKSks0VkhCRE53b29GcFMxK3pNdk4rbGVpL1NJNkdtQ3VzendBbHRjUGM4?=
 =?utf-8?B?c3lrUkQrNXNHSXpQOE1uNFRYcHRGVGEwL1NCZ1FpSEVTN2phclRCL0NLWmVp?=
 =?utf-8?B?b3pJZVZiOURia0VUaTYvNUtZcDUxTUxta1NudVFWTzZtSms0MGJRcUtpcmZW?=
 =?utf-8?B?MHJjeVNVZmQyQ3p6Sk5Id2V2NTZLM0ZhQ0FtMnljT1YwMkpGdlRkOW1oY0ZN?=
 =?utf-8?B?R1hsWDYrMXROR2lzbTJzbkNVMVVudXFWUVN3TWt1R1BkeUlRZlJnQWhYN090?=
 =?utf-8?B?dkZSWGFGWjVKaVJmbW51RC9DcmllZStQZCt3T3dITEdzb2NueUxHMkJqVW05?=
 =?utf-8?B?amU3L1EydWtFUEM5UjFKa3NCMGhCV2pKZE5DRW93bnBxaFpQOEgwa2JOK0Jz?=
 =?utf-8?B?RlNVb3dkSzlibXBDdEhjVE1yOUorV3A0bnBxWDZOc2Z6MzdXbHA3Mm54aFBn?=
 =?utf-8?B?eEVPd0w1SFRNbS9icE9oRW1vZlh1QllCdnZXRzdkeVVQdm5ZWmVQZTU3V0sw?=
 =?utf-8?B?ZDY1NGVPWk1rc3FlbFhmcDEyL01DVEM2M1JqVnpvZzQxQkJtbW4vZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09648cb5-8e59-47fe-838e-08df4f596868
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:15:53.4549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j965aK+2MIwuhXgcat0VadEqxfru+cJ23L8Z7Nay81PV3GmupmZ019mIBIkLoqi38a/mVtNwAzLJuZpowYefxdD0VciQO/DCPbm4djAClGk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9539

Hi Uwe,
    Thanks for your review.

On 2026/11/30 21:42, Uwe Kleine-König wrote:
> 
> On Mon, Nov 30, 2026 at 12:06:44PM +0000,sashiko-bot@kernel.org  wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Low] pwm: meson: unreplaced XYZ placeholder and incomplete commit
>>    message
>> - [Low] pwm: meson: unaddressed v4 feedback on MESON_NUM_PWMS and XYZ
>>    placeholder
>> --
>>
>> commit dc63cdb88cc6bfabf5cc70eb8f664cded9a113d3
>> Author: Xianwei Zhao<xianwei.zhao@amlogic.com>
>>
>>> pwm: meson: add the PWM count driver data
>>>
>>> To prepare adding support for XYZ which doesn't have 2 but 1
>>> PWM outputs, make the various loops iterater using chip->npwm
>>> instead of the constant MESON_NUM_PWMS.
>>>
>>> Reviewed-by: Alexandre Mergnat<amergnat@baylibre.com>
>>> Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
>> [Severity: Low]
>> The commit message still contains the literal placeholder "XYZ" instead of
>> naming the target Amlogic SoCs (S6, S7 and S7D) and has a typo in
>> "iterater".  It also omits that this patch adds npwm to struct
>> meson_pwm_data, sets .npwm = 2 for existing variants, and passes
>> pdata->npwm to devm_pwmchip_alloc() in meson_pwm_probe().
> The typo is mine, please still fix it 🙂
> 

Will do.

>>> diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
>>> index 3a28c853089f8..422aa8bb20b44 100644
>>> --- a/drivers/pwm/pwm-meson.c
>>> +++ b/drivers/pwm/pwm-meson.c
>>> @@ -108,6 +108,7 @@ struct meson_pwm_data {
>>>   	int (*channels_init)(struct pwm_chip *chip);
>>>   	bool has_constant;
>>>   	bool has_polarity;
>>> +	u8 npwm;
>>>   };
>>>   
>>>   struct meson_pwm {
>>> @@ -440,7 +441,7 @@ static int meson_pwm_init_clocks_meson8b(struct pwm_chip *chip,
>>>   	char name[255];
>>>   	int err;
>>>   
>>> -	for (i = 0; i < MESON_NUM_PWMS; i++) {
>>> +	for (i = 0; i < chip->npwm; i++) {
>> [ ... ]
>>
>>> @@ -699,9 +710,10 @@ static int meson_pwm_probe(struct platform_device *pdev)
>>>   {
>>>   	struct pwm_chip *chip;
>>>   	struct meson_pwm *meson;
>>> +	const struct meson_pwm_data *pdata = of_device_get_match_data(&pdev->dev);
>>>   	int err;
>>>   
>>> -	chip = devm_pwmchip_alloc(&pdev->dev, MESON_NUM_PWMS, sizeof(*meson));
>>> +	chip = devm_pwmchip_alloc(&pdev->dev, pdata->npwm, sizeof(*meson));
>> [Severity: Low]
>> As reported by Uwe Kleine-König on v4 [1], can MESON_NUM_PWMS be dropped in
>> this commit now that the channel count comes from pdata->npwm?
>> drivers/pwm/pwm-meson.c still defines MESON_NUM_PWMS to size
>> meson_pwm_per_channel_data[] and meson->channels[].
>>
>> [1]https://lore.kernel.org/r/aw01OAIy4gGjXvDI@monoceros
> Oh wow, I didn't know that Sashiko refers to other reviews. That's
> strong. I guess that means trouble if npwm > 2, this is exactly the
> failure I had in mind when I asked for dropping MESON_NUM_PWMS. Maybe
> add an assert (BUG_ON?) to catch that?
> 
I will add if (npwm > 2) return -EINVAL,  BUG_ON is too heavy.
> Best regards
> Uwe
