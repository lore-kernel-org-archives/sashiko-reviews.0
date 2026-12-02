Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796233380;
	b=F4ZbEHhxy1AU7hD6Qhgc0g7MuhIALRQlUPsmR4HiIxnSP5eE5qhm2nxcBaCIKDXvPZeU
	 hhx0w8x8KsyCpwh47DrlBQoEi1RHuboFWVl2M1aMu5pYbP3i1OoBRKngwNUPY98vxmF1+
	 HddS00in5k1aOU27olPJlWAv+wYh6FrK0VE6WMb3ZHWdvGimOST9mTy6F50FKrEDNlM9C
	 NxCG41IA+qA8RrcxvPU3BIeffzjLWVrkt3qA9DNHFALxXdlwXIHmwGwuPboqsn5uUDlVp
	 Khi8MgA3BA7FvmAwYRMf+O+H0nWgH3atS8bfLH5X20hTW15iNUJSv7RTCUOOnxPmqAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233380;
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
	bh=Im1VvVdIpTnf/77TlAPBVBHPHKEXcBSzDWlRbPc6AxU=;
	b=DKGeUZLkrxsMhRnLjpwknUKpRvA9DDVVL+2Ry4eUc2L58lBN3kqQAatnDwf7DdzKiEJM
	 Ev4/TDwaKy187JwVH9ixxACCzelgranYjtckGPIp77hoKfxxrn3AN0D3S9NwKQp7mnQ1b
	 tKdIjPl+/PnB3UcxgALle6M1dUrNkzjHcSc9ac/jYKLozRniAZrojWT8KuG7oVOWy4OLn
	 rDH3KFf81ceSqbGH+mQjJn7Ao3rqbKrq00iYYHqfx0rYLBd13amcR7LqH3tWZGxJ9oOC1
	 xxEaAmWd4GdWQn9cXYAVFuqAYJ2HSUrX50SJUyOkIIlfyY+JJE7NxQyCW/pAW/wNywQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LCw044Ir;
	arc=fail smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8572A606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 17:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8572A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LCw044Ir
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796233380; x=1827769380;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=Im1VvVdIpTnf/77TlAPBVBHPHKEXcBSzDWlRbPc6AxU=;
  b=LCw044Ir4p3sVRtPCUde/HKR0/2KrkJzt+EslQebp4SbqRE4ydnKtDLz
   VBDbnRHsaa14N7PIi6ASzwPNp6kGuYhowUHVKXyH4s9uLe0DHzJmHACHV
   JkqFz0yR3BXTmjFU1IYtm+5fYCahN9pmglFFGr/hPb65q19pS/WaWm0ZI
   QkBtv74+9znRfuKKzg/M5W+3s9kDhcH8GneGM7j+dt8pouu9Op0kEJfXd
   Q4lUY+9x/FsLNWa5VyRl8yir/Rdk+8apP0+EL870olonBaJsRjzM+hrS4
   Og45M9SKTSo+wImrMphIWwBV0p99oW3aMy46yUEOPuPpMXpKF858xyR6P
   Q==;
X-CSE-ConnectionGUID: kNbn84fSTlm6/l1BVP09fA==
X-CSE-MsgGUID: B/cqQLy+SHeqHJPOasMCNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5082041"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5082041"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 09:42:59 -0800
X-CSE-ConnectionGUID: oolWhUVURKSuuPzay1F5bg==
X-CSE-MsgGUID: o9vf/I7XRpWipWgRVj4i3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13529051"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 09:42:59 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:42:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 09:42:58 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 09:42:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vI0/vX+sUeNqCjONxX8TAttPWCvOWBEqkKIyV2H9DgjOFzFKw7edOuZ6GFc6IaWe1Oz0vPf4LfKFWLwcY0w+J7q4aov6LEGOT9TP5qrtmtYN6/RfarDF1c+7kWM2xKF7wqEGDw8+Se+N8nDav68ggswDTYcc00oYHRVled65Oj8C3XeEsm89eFmohmx5MBhU6yvw7sO5Za0jAkGzyDiELUAisRNrQPrJNH4ehvE/UdIHmLo7Q8T6FZ1bc3wlLxdDGAofoi31Ae3UPXm7R8RDhXA2ZrYkUcHExWn+zhZvxN+BcdtSBtVRi+CR1LTduttsLHlMsr9p9Y9nCJUXrwdg0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IORSboSD6HfhthVjmij3gFFT73cjR/RXdrz0+bc6IS4=;
 b=a6v0ykmaIqMnF73RrHGhotZvMoglEiWsMpMZlaVmQ6XoXmvdU1CJ0jp6t9Ude48ntfZDcCN6+r7QL8hmlmvNDIF3qcfm933mMcRHKerknCogyfcxZTYxc4cu0P1f5XYdzCh5D2oqqpiGORAez/YLWRNi2eCZ0pdf7p5jy2dFfgxVnYgsQMNsLCzB18++Vr4IA8f7PKfaMvLrxt2Pxr87bivjANOWP1Rd4sAeW2nuzaB/ukfv+nUgpYLWAGvyME1HTyX9IqaGmghAC4swg9HkdrDyzyx2yD1aSEZ8H9hd+fcde/k+hf21eN7O1DIp9YjZ1l6g1tSEC1okDmphyE79fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 MW6PR11MB8438.namprd11.prod.outlook.com (2603:10b6:303:241::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:42:49 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:42:49 +0000
Date: Wed, 2 Dec 2026 12:42:46 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Bai, Zongyao" <zongyao.bai@intel.com>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [RESEND PATCH v3 2/3] drm/xe/forcewake: flush delayed release at
 power and teardown boundaries
Message-ID: <axBYlu6yNnmkOVrq@intel.com>
References: <20261201230744.680448-1-zongyao.bai@intel.com>
 <20261201230744.680448-3-zongyao.bai@intel.com>
 <sashiko-outbox-244380@kernel.org>
 <IA3PR11MB013943985E300CE17464A568ECE04C2@IA3PR11MB013943.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <IA3PR11MB013943985E300CE17464A568ECE04C2@IA3PR11MB013943.namprd11.prod.outlook.com>
X-ClientProxiedBy: SJ0PR03CA0099.namprd03.prod.outlook.com
 (2603:10b6:a03:333::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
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
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|MW6PR11MB8438:EE_
X-MS-Office365-Filtering-Correlation-Id: b41a30c7-b839-4ffd-51e6-08df509baecb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|10067099003|5023799004|11063799006|56012099006|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: r7FDlyBCGlV0Ltosq1IyTHTN+RbYDBciJXOknarhDSdut3oQ7dYKKbFUkqBp5Qz+FiVLbplhRenBesmgsSRDgH+c58wRXQZ9iXGZRxQjNR0hg78KrrmZx0pTOTqyfpTeSZ04YNCAcyi8iLxdtz1panyhYXLBgsQXg5OaeK1r0w8ZBBc52N3UazVpFuflz1hswBOW2GGqcm4ePwkpoJdn9oaiLJxD0W1Eka+ZK8Q3Tule4uN6j9ICsa40V/RjdxoyQMY9GDpEpl6nUCeYb0lBgKwEmo974K1/eV9JGIgflRlKr3V0QF87Jqy1Swx1/nlP2oJ0GnA7fVH4xn9RbYyFxVde6aF1sq/DGP/mNnVJJQFkp5QEo3ZxAIdkSi/wveUJOnZALAqOeUP3S2db8BkD4iirNRf5sYvQMKNGg41eK4dPWa2PWxZXEdt7rYwTnsS+oo7dOgg97AbfG02flkXTpOTROJ28SRM6Exmfs0mRJsiC+56eis1qnq+4gSW86BnqhSH0GS3pZHMR89gWuoMYOfg+CJEaftQKSUpJn45gEF+sZd2U+0QLVl5WoV4k/FnUq9aWX6RgiafIkuNSRFsCKoM7sL5TWm1447dBEw31dgY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR11MB5990.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(5023799004)(11063799006)(56012099006)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?7yrlzEGoOBuLS0emt816EAbViO/T3hK50bxW6bzYvJcF9MBRJUqKIrvXhG?=
 =?iso-8859-1?Q?M8k0tqcwICanRZ5sONyy/zRjk1gI607BeCEKpZCzPhKukF50oFHl15tD4C?=
 =?iso-8859-1?Q?O9EYrubfY5YxCH0eLDLDJcc54Ci599bV71yHn5jn58LnILd5vULsF98rab?=
 =?iso-8859-1?Q?jhwkzR11Kc6YRLf4a+UiVevbbTudBLDZLKeHXkg14KIR/EKwu8skqIm6z3?=
 =?iso-8859-1?Q?bUbzo7hK95RHVVWNXmmHQC7u7mwxJGUnLFrUQtLK8y9V2suzvuAV0hWkXp?=
 =?iso-8859-1?Q?BivjrKA5aAoDiH+O+TuuedzsvcV6XzKdopo40Qjwrum+hWXacsIvQe1/vk?=
 =?iso-8859-1?Q?FVPYEZBtFRJw3yYfLf2YBkmVu5TQF15FEmV3u9fPnnIxGpv2iVxdrxmaSX?=
 =?iso-8859-1?Q?paECG2YtliqmZYaQ9b5ieALXT6N73fsKTP6HJyA4PZE8Gm0RE55JpuxFos?=
 =?iso-8859-1?Q?mwS2DFV6IMoSGBGSRO1wUQVrvTXhO9PW7bNzzU49kzvXhlVCPZvfpx3qof?=
 =?iso-8859-1?Q?p1SPClOiIoFC7vNSt2K30DMfRUnGYyuMDOLDrEy6aSXBXFt69Y49Yjg/6D?=
 =?iso-8859-1?Q?94fI8qa13BO6EMLhkn8w1Fmif37vn27ICeFHFeAM7D9YUDQiRZ1zvmUBhr?=
 =?iso-8859-1?Q?od3o+oJzxSSTJ+T72PBL4TnYxbZMAevsktOwg1wQmjWNg/MD7LxfH0Z3xT?=
 =?iso-8859-1?Q?z2y3bgeCSGNT3FLtP9R3RKRYUm6/B3QCWmKw7e28H7xIGU43Il3sAgxf/y?=
 =?iso-8859-1?Q?jKhLmlGVwrXQZBkm0Ms44GIYViH65g2TbADdxpBahHwYgVW8el/owDz/01?=
 =?iso-8859-1?Q?SZ1l2hbhU7XgSRFXurB3fBFdlke1O/O4/ZubcPGyq8QUWRcACjuChk7frl?=
 =?iso-8859-1?Q?jVlS4mZclqQyXXG84Mhhy4MS6wH/ZSqyN2RFHtRIkIg/HI0eg0hSBePC5o?=
 =?iso-8859-1?Q?Qld45VWk7eWvClU+yBAPLpfe86D2/yT4NTf+Zi9FewCtaLFN3aV98Tfjph?=
 =?iso-8859-1?Q?oTR6SRh7X9wgune5ReVSGmDCFy/hASAMu6HplS5vFZd8LenuCyiM/puhGv?=
 =?iso-8859-1?Q?OJZ1V4uURkpk/OSKbSihKDD4n7ZJqXMBOp6SeYF1UgbPozKPeW27d8tkIp?=
 =?iso-8859-1?Q?zryjxfc6s9cuSC8aIX2H42V65rVNxpcnaN/XylcjS+Hw82pU4+gKYK6UaF?=
 =?iso-8859-1?Q?fM05gDDBjHFDGpcNptqNvKDgxST3CrjhAYbkKjhHAybgRaAhbzq10kiBYK?=
 =?iso-8859-1?Q?su2HxR5RPk/ro6EWUfWK+S+Kcygw4iwR/BELrjGs7NeeZ8BDOTNedZKAMe?=
 =?iso-8859-1?Q?s6zerEJIf/3z7Wxs/qL7cf0RGAmr6hK6os496AddfACZxWIalmGkfLVdmB?=
 =?iso-8859-1?Q?pH4lzSyolExS+ptNcThEPkUIoyegbWd2WoZkuFwpO5B+GlGEYDiYy+qKD3?=
 =?iso-8859-1?Q?+2MuSvyO4n6WoYuiaoM4URKjlo+w6WXUJ/tdLNfvmaaCTp0Gc6D6Ul2xen?=
 =?iso-8859-1?Q?dAZmtnGumE3gXQiyKgn6YN1Si1E8eRC54rSdXzwKGk+c+5WUAAHCR1nw9l?=
 =?iso-8859-1?Q?YzeFqzDgXDx/IwtdXhPPq6oslbQrfe57oeY11/ssddQ+dgeHCw0//FycjX?=
 =?iso-8859-1?Q?DYifoxtc+YokuyzgNOkYbshyCtgBkY1te11g1uUg+nO4SQjn+x/Z9luszw?=
 =?iso-8859-1?Q?aAg8/2ITnV/+eCsQsAyrPcBMMWvCZAZECRYDvtNZ3FdgkRnd8aue7vmNHm?=
 =?iso-8859-1?Q?yrRyhdQbZ9b13YR9zA8OmjGWD82domAUEJ2WqDrbHJ5sdvroymqxMq95Ze?=
 =?iso-8859-1?Q?/Okpd0xHEg=3D=3D?=
X-Exchange-RoutingPolicyChecked: bYeqlN99VQJBmEKqeli3+zW1A8rT48UifxYlyYzLiKqOuRuZRVo6YmrYFxwARwPGG2/7V0SZMHONzGwHnSBCWW59yPqzvYOU967CuMcGgL7giWApCB4XvyAss4F4b1AAJT/013vjtemohz4eq+UZDLhhSUdV+isDLugdY9qGQrwimzvMCEg0l37dHlHUdjjvgD+3FKbh1zyFF17pcy6Yc9LyYnO+hMttaF7Dtjn/4cvgply4BTaF1ZmwfFwTc/wRtbj05k5cOrLDHlGTBnUUV5Lejlih15gnBQy3eqG/kPhm9aaTkrcI/IiSml/kDtfN4syEwoBuQ9+YdHCh/J279Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: b41a30c7-b839-4ffd-51e6-08df509baecb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:42:49.5106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kGjlW+HuVVbJsFkAOD8YBD22ZvpTYtMNJSqByAnO6T+knuJxMljr82HDe8iGdD7oo2pjk6CYMrUI8fVGuRkoYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8438
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 12:18:54AM +0000, Bai, Zongyao wrote:
> A new path of FLR is merged recently. it skips xe_gt_suspend(), 
> so the flush added here does not cover it. This series was based on an older
> drm-xe-next that did not have the PCIe FLR prepare/done path yet,
> which is why it was missed.
> 
> I will rebase on the current drm-xe-next and flush the delayed
> release in xe_gt_flr_prepare() before the reset, while MMIO is still
> accessible, so that no domain is left in delayed_domains across the
> FLR. I will also check that nothing can queue a new delayed release
> between the flush and xe_pci_reset_done().
> 
> This will be in v4.

Agree with this.

Next time, please avoid the RESEND tag, which adds nothing.

with that:

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

to the series.

> 
> Thanks,
> Zongyao
> 
> > -----Original Message-----
> > From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
> > Sent: Tuesday, December 1, 2026 3:25 PM
> > To: Bai, Zongyao <zongyao.bai@intel.com>; intel-xe@lists.freedesktop.org
> > Subject: Re: [RESEND PATCH v3 2/3] drm/xe/forcewake: flush delayed release
> > at power and teardown boundaries
> > 
> > Thank you for your contribution! Sashiko AI review found 1 potential issue to
> > consider:
> > - [Medium] drm/xe: missing xe_force_wake_flush() in xe_gt_flr_prepare()
> >   before PCIe FLR
> > --
> > 
> > commit 9c538d813afa70e3cd0f25e79eefb0e7519a510c
> > Author: Zongyao Bai <zongyao.bai@intel.com>
> > 
> > drm/xe/forcewake: flush delayed release at power and teardown boundaries
> > 
> > This commit adds xe_force_wake_flush() and xe_force_wake_stop() to cancel
> > delayed forcewake releases and put held domains to sleep across suspend,
> > shutdown, and device removal.
> > 
> > > diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
> > > index 1d2fbb8a0de8d..9c8c315f63b24 100644
> > > --- a/drivers/gpu/drm/xe/xe_gt.c
> > > +++ b/drivers/gpu/drm/xe/xe_gt.c
> > > @@ -1058,7 +1058,7 @@ int xe_gt_suspend(struct xe_gt *gt)
> > >  	xe_gt_dbg(gt, "suspending\n");
> > >  	xe_gt_sanitize(gt);
> > >
> > > -	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
> > > +	CLASS(xe_force_wake_flush, fw_ref)(gt_to_fw(gt),
> > XE_FORCEWAKE_ALL);
> > >  	if (!xe_force_wake_ref_has_domain(fw_ref.domains,
> > XE_FORCEWAKE_ALL)) {
> > >  		xe_gt_err(gt, "suspend failed (%pe)\n", ERR_PTR(-
> > ETIMEDOUT));
> > >  		return -ETIMEDOUT;
> > 
> > [Severity: Medium]
> > Should xe_gt_flr_prepare() also call xe_force_wake_flush(gt_to_fw(gt))?
> > 
> > When xe_pci_reset_prepare() calls xe_device_suspend(xe, false, true), the flr
> > branch calls xe_gt_flr_prepare() instead of xe_gt_suspend():
> > 
> > drivers/gpu/drm/xe/xe_device.c:xe_device_suspend() {
> > 	...
> > 	if (flr) {
> > 		for_each_gt(gt, xe, id)
> > 			xe_gt_flr_prepare(gt);
> > 	} else {
> > 		...
> > 		for_each_gt(gt, xe, id) {
> > 			err = xe_gt_suspend(gt);
> > 	...
> > }
> > 
> > If a forcewake domain is in delayed hold when a PCIe FLR starts,
> > delayed_release_work can fire while MMIO is disabled during the reset and
> > trigger sleep ACK timeout warnings, or fw->delayed_domains can stay set
> > after the hardware FLR resets domains to sleep, causing
> > xe_force_wake_get() during post-FLR xe_device_resume() to reuse the
> > domain without waking it.
> > 
> > --
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261201230744.680448-
> > 1-zongyao.bai@intel.com?part=2
