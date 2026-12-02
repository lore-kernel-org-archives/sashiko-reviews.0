Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796245683;
	b=TawMeVHGw8ZkGZg8g360jdyuguOsctH3ei5bupsuUDBPZfV1DuHMRCHQvuIDc/zV/A4W
	 VuWQ4SDrWH7IurLQ8CZ31aqyeZw1Tw5GK1tL9qKghmTwiB0UIrgIMRo78qdKRTTlX3m0J
	 i3kLuJbyMNSHndA+zRlHy+xHRsNSHJ15XqKtJCpbHRhZkXWm+5K8e6JCX9RSLY1ayOCV4
	 ZYNyK7gLon+L5dMYVdRJ9WqG4lNiYIJxc/ZumJILqyTpPs12lRF0s9f6sWKTYaviQeziB
	 DvXhS6EZkk3JXx947dIM1J5JT9RCXc1s0PK2Yydgyq7tLzNONOxI4We4WlKPhd0K4lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=1mLr/etvKDfPeCEBWDhqwvNJaQwCM8rmeGvdjgdeXXk=;
	b=MDv3Fzv1SUNgeFEoeLLgjRJ/9Z7ncf+y93iiy/8qtJ60X1EpCDvssGxesMoP3ZkkunMb
	 hAMqdn/GXvZpkerFL0CtY7VG9gBdX7Ly6rXkYFzzk2l/iSBh7SNSnJTD0Jr08dtSLcMfi
	 2BhuRbB4Q//otX8FobFJEG3piAr9enOpIoiQW/6ba9TYgbRSgja9krjq9NorabC9SCrBw
	 HO6jGdHLWWIY9GevkqikPthKDAvVlDS2IKEHdyEYLjVk/+XL2tmRcJHq7b+xpIAs6D7oV
	 KyIXgByoQHIHxrGK+blCzT/8GvfdWshAvRJm+tXmgPTBkSPe4Z/zuH49LjjBpI8apcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WEurAVt3;
	arc=fail smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF63606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 21:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF63606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WEurAVt3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796245683; x=1827781683;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=1mLr/etvKDfPeCEBWDhqwvNJaQwCM8rmeGvdjgdeXXk=;
  b=WEurAVt36E1+huBjx5RkV/t1V4baJHWtZRArhjZfzs7k2tTPwQAxhd/1
   QQVjNJ3Q46aET8vnbOF5avb4uXIVc1FW0ybjYg9YKdCASCA6yPVkGth98
   ncGX5fmqmoniPgD7SLxVZgGquPhzJAyTNI4OVYq8Uo1HGgjtcmRZxCLqF
   dlAvXenzo72Vexdbzs+RxKHYuvn6TDw9Mu814p8Ym/EyERvowoVGOZR7w
   /P8kxHJ+DRRftMHN6VcZ1vv2FsWYYn0Z7/xc+bomVy7reRMAd3Na4RhmV
   CUvptsf/8nLBs7oaJBrRa+q965crNokLUSv2mBsHi5qNWC9U9L1odE0/p
   Q==;
X-CSE-ConnectionGUID: pYW4UO41RnK8kYk2BwEs/w==
X-CSE-MsgGUID: LpMQVkTMRr+hKzmJDLpAnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5086576"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5086576"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:08:03 -0800
X-CSE-ConnectionGUID: QrgXZT7cQBmQcXaOAzxkLw==
X-CSE-MsgGUID: y17Onn+fQ4aupXKd4sfixA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13558865"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:08:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:08:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:08:01 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.33)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:08:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pQwsxFrPPBVIiHYdYLVuAxujms1Gk+yy1CLWu9TZsZgazZLsaX4z5qcJMtpvkCCL98VUmsqVxGII7Fsl2KthnBH9TG5IKfAmP5n1pFZMV/feYHNrerV5S/0w969y+A8b7UnOFRS8qpbIviz5scTpYsBCGCUiAFvuuCNRwrcZo9Yy8wU8B+QGoRiG8qfY3OZuv4v7rS9cGwMtFFecF1f8M3w75T+Hv3/bPl/5mzymQpt0dwKCEMQzXW+hxgxJZZ5I1Y2wischdNShAJZ7s7ecE6pAeNCCT5G9pZBa3G2HjVKGgajOLyX2zbegtTdJSnhw2xwgqiqbREIamaykKOoBPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2bI96PEokJZIGnHy6HdUlOISrMSw78QDBexYN4GG118=;
 b=LST1FlStMB45OHlh98LQ/1K0nNv/CRf2bAn+nMBvUmNrQddZPVzA96I/QQUhR7sHlZCRMHMKvZvAWDw5XmpGKemuKlJ4b+AKCNADvh8mW5EsxsdKD6cwQQquB16sPlZBvqGCVxgkCu4kkbuOF50AoHqZpjumGhatIH4Y4SSm+1Gt+vEDktCOUbOAOAI7IWLdY3GqMse9rzUHpeXuO02VJW2em4DxeYe66PZxiqQCH5sVv7oYxd5203aGrL7vs1qg/O4iDqlhIONIH5g4Lhpkb9093sxDm1+7Xm/9yKcD+p51vX5ZedoW4VKCgl/3uvJwcJG1X05CSXrFWkddnm/k3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA1PR11MB6442.namprd11.prod.outlook.com (2603:10b6:208:3a9::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 21:07:50 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:07:49 +0000
Date: Wed, 2 Dec 2026 13:07:47 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v4 17/33] drm/xe: Skip self-copies for borrowed pages on
 defrag moves
Message-ID: <axCIoxt/kRPWLuix@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-18-matthew.brost@intel.com>
 <sashiko-outbox-244476@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-244476@kernel.org>
X-ClientProxiedBy: MW4PR03CA0007.namprd03.prod.outlook.com
 (2603:10b6:303:8f::12) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA1PR11MB6442:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e9f4f86-c026-4441-cd2e-08df50b8520f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|56012099006|261028144727099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261102123227099003|261026140227099003|10067099003|261009223027099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: OiElfQFrA+jV6hRgxNOCFUC6MUgC7B/BK7T/hw7f3JAtwXLPm3+kxszaMKPRQlD5gd7aEywzwsT9By9QbHqbOdtDhR+ZfMXfSn7TK2ztwmlNKNg6G25cLeE6OqgfkURA+xWEzxX1hpQKagmfZfsLW32tNm/Y0DY9KJ5bDWYXKHVkXVhwlJMrha2N215JeT5AlyBq4TEWw4IicpjRaK1YbH8HbwmvEd/gC18eGBFFd8xW8SMJcTSop5e1cwTMNwmL3ahTIse0ELrMaB3qgPmceJ7tetX+7Ef/Qs9cJTNAlXkgDtNmr1lSNnVOQqmKn4Sk16KoLFuzEG/hx5kU8Ij6DelJCsCZR3XAyA2pDFDL97g69xrBYqLyFL56JKzh7JF2osceEE+yFxN0YLF97SFmbZOES4VRzG2kUN3QodUyN7KhZRNN9oXorezKlV3dG0WGunQCN8cmbh/C16PXpHGHDHX9JqS0Zqlq5hUaNobe7nRqEeVYqb8ZwtoGUOdlXfcj+BNi2XMEpPGvf59U4QuBMFYE9qg5rQ64fG3c/WFf+Zfvy5uo5KqocYI0qwobDVQYh/7BLkSfgAKmBB+OzOVa+WtTdiUNVts4c5t6q4BIWoU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261102123227099003)(261026140227099003)(10067099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?QwHWFCB3foTb+aEQrVh3Juv0gfZhhzZwb8nfq5pAphEMh5Ir9WQIx+VfwI?=
 =?iso-8859-1?Q?h/l/pEp/t0nkQgDjnpkcI5rwurEZ0iLbyXIEZ+pwaEzqwm0j9QfQ2g3/jX?=
 =?iso-8859-1?Q?hgbIwxSg2x/3rlaA0R7IwRXOsgoPFIJpaqeQPUhs38pxliQBFMszDMW0gD?=
 =?iso-8859-1?Q?0bXHLR0lzkIwdUZBlaTILjWCS4kPgOSDfRgm9h5tU25+mAG5o0SxLQUtlz?=
 =?iso-8859-1?Q?0Um+lW3ZVJ4vbrz1E07ZesvnNmTqKuMiQvxaaVh8wf5fGLD/enpOCssNWQ?=
 =?iso-8859-1?Q?ZQMPjo2XvvVhtC15xL2CfDxKasmq41dExNMT29Kcd4gGm1uzNTk2BgZCpC?=
 =?iso-8859-1?Q?67Tec5u1rZuZsNHN94TVOndOZbDD4PE3ELlysTVcCuTIXZk19jBaH3yDeX?=
 =?iso-8859-1?Q?a4CnTdIOspl4Qdqut0QRia+6lYb1LErxGmCaqj+vgRC+ULm1Gsz726zyfa?=
 =?iso-8859-1?Q?MN+Wmfq7Z5TUpkmeeEAW//O8obKOD1l8gBLq3HLj7NQXSEk19IK6LZENYp?=
 =?iso-8859-1?Q?tvwarJmcLDAPrih8jnJ3af33FMTjcEX/Nfu3ilTCpdfVDCcILdRyjbinjg?=
 =?iso-8859-1?Q?qtRE0pzDw5oShqzw1aA5/iC9CCpAh6BalxUfsyy7tuYY1lFos/bXoork8H?=
 =?iso-8859-1?Q?VIHaa5gSaEdTLyqYWZ/DK7Lm8C6VgEMWGMzMVqdWFCvAivqtpLf0PmzBXd?=
 =?iso-8859-1?Q?BW3N6eqhJmQMvLEn9/oQLCrOhbzpVucTZhfvTV53NG09FrWN/Zta1rai4c?=
 =?iso-8859-1?Q?HJ0ax++8nxOANWKbgAdxkGzpjtT0Ub6uAeHGo30AWemCE7i+NGI9P3jCrI?=
 =?iso-8859-1?Q?Ti8WyUmLmaqiMltzlAr8N79jjh49hHJsrpa2ngCUiraA6aWHmiadYiglfa?=
 =?iso-8859-1?Q?8rzyvTwQ5MsABafGPt2r8mYQag+wSxPm+JtTScgGE2wKis6TdDpo3lEdcC?=
 =?iso-8859-1?Q?9OKlzNI/wtzZrbDyXB+3984OZC0v+FVxI4E/J++uvJAn4vJ623G6xnsPWq?=
 =?iso-8859-1?Q?W+BpknAYx6dHVlslH+5b0xvCzplpMuwKuRy8aj298FNgkco/jjMT9B72Yb?=
 =?iso-8859-1?Q?OcBo1oHHBc+H3nHJ2Jv0lxCX6sedsXzHNDCyVlEZ7nT4o5/18T0EgR3xYX?=
 =?iso-8859-1?Q?/+li4xOPg7+yLAe23yJNBp+wCfH1dydyyMVoasXuWBS8sycpYRaOUGYWLe?=
 =?iso-8859-1?Q?ZrOMU6RxtS830BOT1HTp+WwbhUUADw+X9ugUqC6CzXRjJ+Z3PxVugXxoyj?=
 =?iso-8859-1?Q?hJxengn/kDHDCXG4T5o6U3Sr24KKER/XncR9BecNkHiAa7x4EY6E5YbVQ5?=
 =?iso-8859-1?Q?100PY/zTU7Z2JlA/+hzMp/thoCOFnE2wk+tC/+KdkQeBoHQlmQfToYZYvB?=
 =?iso-8859-1?Q?gALnUfO0lzixQCyoAmlJgf8QsdRARpZijF2goMHCa6iESp3UiOZDl6UD0t?=
 =?iso-8859-1?Q?z9nioQ28JUvHIzdA+xb6kCa8tQZkSKedCpeo4XtRN0l7wnZa2Wz+q8uaJB?=
 =?iso-8859-1?Q?aScBuk6m1m3P6BXOTWWy+iZUoh+hdBSuX1bq4PDzBXiXeguDcCbpr0S+jS?=
 =?iso-8859-1?Q?qJ3dZ0gkzyiHuDjuk9ZVE0ZFmw++TivdEupV+4V/o549IdPgiT4Cyxnia3?=
 =?iso-8859-1?Q?TWDg1j1V91w3/gODsIDoSXiDVuK0TN7iy8+jcr2XwYgzSbWkGRiwPUP2Tz?=
 =?iso-8859-1?Q?sm2Gy8zp03kfvVBNwyPfmzgRDFkKQ8D9XoERWa4pR6ePQUEF2ibvnL6z2N?=
 =?iso-8859-1?Q?ZQkUVEjmwmtoObRDA0ukxjN+FV6qNfJJftIhIZuZj/e3m8b6Mxqu1TrSFQ?=
 =?iso-8859-1?Q?rDE6DaQYsQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: P4rU3840MiEw2j0Ltm3wPdC52EB0G7x9LMNA+hbon7h5pISC/9DVDB5yWqrDuZHIPa4S1f3lg6nADefwjDz7tM6Ev61+BeCLli0zMlebbJZQ8R6UFHl+zU3gOLNnHaqz5UCwd+z+FpO5PfFYosy5pvaFQtthcE+ytcR3CFYJqFhoxv+4dW1GFfp8LbwrnscuRk5xILenCP+F4WQM95HGYTT+6QMzsTV7qmcvRS1IzbI9Ui5BQD1tP4lDiSKa4CmzRSzteuPNxMW0edvaYngL3f0l69KM2givqpcWL/EaorIU05FOfJbzwyiwSVeiU18829Hvk7JzrbDT5km7q8Mw3w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e9f4f86-c026-4441-cd2e-08df50b8520f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:07:49.2307
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: srKT9DDipM0DBAcG3VYWDbbFE50LZiVFKUEr6yIxdtfWhueUsYgndHhUqX3cIeQ2mMSkvvfcQho99QoS+8JYDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6442
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 12:16:50AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/xe: premature DMA unmap of defrag_old_tt in
>   __xe_migrate_copy()

This is probably right for the current code but I'm making some other
chnages based on Sashiko feedback in other patches where it is
impossible to reach __xe_migrate_copy if every chunk has been borrowed,
thus this is going to turn into an invarient of not possible.

Matt 

> --
> 
> commit 79dbefec79082a8241c1d487779c045062f2a820
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Skip self-copies for borrowed pages on defrag moves
> 
> This commit passes the old ttm_tt into __xe_migrate_copy() on defrag moves
> so that pages borrowed from the old tt can be skipped instead of blitted to
> themselves, returning a signaled stub fence when every chunk is borrowed.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
> > index 0f469942ae6e0..03e9164e28957 100644
> > --- a/drivers/gpu/drm/xe/xe_migrate.c
> > +++ b/drivers/gpu/drm/xe/xe_migrate.c
> [ ... ]
> > @@ -1529,6 +1624,14 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> >  		return ERR_PTR(err);
> >  	}
> >  
> > +	/*
> > +	 * Every chunk of a defrag data pass may have been borrowed (nothing
> > +	 * copied), leaving no job and a NULL fence. Hand back a signaled stub
> > +	 * so callers always get a valid fence to wait on.
> > +	 */
> > +	if (!fence)
> > +		return dma_fence_get_stub();
> > +
> >  	return fence;
> >  }
> 
> [Severity: High]
> Can returning an already-signaled stub fence here cause ttm_bo_move_to_ghost()
> to unmap defrag_old_tt's scatter-gather table while GPU work is still in
> flight?
> 
> When at least one migration job is emitted, __xe_migrate_copy() chains the
> first job behind src_bo->ttm.base.resv (DMA_RESV_USAGE_BOOKKEEP), so the
> returned fence does not signal until pre-existing GPU jobs and any async
> TLB/L2 flushes queued by xe_bo_trigger_rebind() have completed.  When every
> chunk is borrowed (for example, if the preallocation bag is already empty at
> the start of the move so the pool allocator harvests the whole tt) and
> need_ccs is false, no job is emitted and this stub fence is passed straight
> to ttm_bo_move_accel_cleanup() -> ttm_bo_move_to_ghost().
> 
> Because ghost_obj->base._resv is initialized empty and only receives the
> passed-in fence, ttm_bo_put(ghost_obj) sees an already-signaled reservation
> and immediately destroys defrag_old_tt, calling xe_tt_unmap_sg() while user
> GPU jobs or async TLB flushes on non-fault-mode VMs are still accessing the
> old DMA mappings.  Should the !fence path capture src_bo->ttm.base.resv
> (DMA_RESV_USAGE_BOOKKEEP) via dma_resv_get_singleton() before falling back to
> dma_fence_get_stub()?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201234915.3305331-1-matthew.brost@intel.com?part=17
