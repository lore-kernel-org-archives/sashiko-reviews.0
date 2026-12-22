Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797981536;
	b=QFlu9o74O0cxETGljDeYztjym6phmoHvEnkBk8BLp//KaKaIgRZ9D+oPo1u3RXPY+73o
	 utCuq6Xu2ZwWrDzYtOE3ytk4aIMVFrKwy0bAs3DlBVtjeJHCv0E66mu59zXCpUYv1txgw
	 JIL4b7NlHz3lT1KHPUc7uSEPoFO3vTbu/sBUwtbMk7dzW/D8bwI+WBXEpPG3RfiItac8M
	 xTswSyz1uEOoGJzmsE6v3wwAZcuNaV8aIW4f9wT+djW4cNDneZR+om9a9CJBgt7udMHMI
	 R6h78EP2R+NekUBTKPpbB2DSUg+cDu9ptcR/Pck76OLxtgF/Bo4x+OYYZKj3m7PCHxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981536;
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
	bh=ix7RIz57xRHPgNVTjAlZMs0OCZl4cjQR8QmM03zeE4s=;
	b=ZA2DOIk1uW59whXNoPZAFlh/K+aUxfFt9Jmz9Kz7GN1NdkXucWXGcsGmYVxpSyzMk/cF
	 vbRzVY0kQk7OhVX6dmYQbmsapydcb0l8OViBuqsu29qdqf53lEySd5s/0PgDWtoYy2/2F
	 v+GEbf+CSAQh/wOyV8MFBpjcCGtDkiF8yuuvhjcXye/JVEZt+4PNDB2a+k9/uXboX9RU4
	 8BaFRGGwJlmam4BprX49hDLoofDZtP5Z2xt/fO7jYRfeEe9XKpM7/5CRjlMSY6GD5ZW/Z
	 DGUiP59uVi7CV8wH6q+L+hQ/8b1kdEow5K6K7RqoAiLdDOQtcLVf09dks+wUl9JAsIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e0PO9b5W;
	arc=fail smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231BE606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 23:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e0PO9b5W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797981536; x=1829517536;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=ix7RIz57xRHPgNVTjAlZMs0OCZl4cjQR8QmM03zeE4s=;
  b=e0PO9b5WGUmy6zRCRt1ZVWJPn4QtFxjOgoZQd/n7wVsr4y8z0wmScuQX
   /Y8jGX6SHcU9ufDfRS3lpFJ/KwJytaMz68eCJUXhC/MXb4UnvCvo49Cdb
   qgszdfLq8zlkRaXjfp0a1JxnfILrudlL/q5JDVwuK0edEb6JzOa8nyNrR
   BNnU+XMgAiEqD8s611/CAuDoGGPsYYe2av2w+3QcOhz4crbuNXV+ZcFOI
   3ho6Bh2/p28y3S8/zvDHSY9WIrHK/M1lp6YQQUTsjTxmwMsQ4HHJazQKH
   hhOJyrAwBzgT1nGUO9o18g/lm9iVlk5ZNieYx+vWZst68aOO+y+kIMhPG
   w==;
X-CSE-ConnectionGUID: hpHBMXnMQf63ZftWLEaxng==
X-CSE-MsgGUID: joznCwohTdmuYqlp6d2DOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7117226"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7117226"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:18:55 -0800
X-CSE-ConnectionGUID: xX3x2LsyQh6Qz0OaCfkNrA==
X-CSE-MsgGUID: 2xbdFsawQ7y283jVTfqQKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19237658"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:18:54 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:18:53 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 15:18:53 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.7) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:18:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GF8fSYxynVILwqZgEJEox9ZhU1Tkne1PB5k/+xbekTUGb8EVtkMYmWHv9CsPBqe9BxVaHYGIltdSjTLE0D3DK5eOxXz+xsMXKosiuEwwnLy3Uz8xwFN852sERUzxz2nP+XqAInJRrYh2UfJEjpxDST7JGzNO3uogA0ETeGnpNh6E+ZU+6v/P64ptdF/k1tmz4ReOqag1TP1DVvYHZlwLQ3+5omtpp45VbFTPjPh+IEEMHgQ56kG9zMn7LB+aCNVWGX1TlQUhxnOOQTTppxr8c/7zFJ3DmMnlWQpbb3PpI5K5V532R8rTR3DSy+RDmc3C3rheR1gQDU0NuRcJx6WaNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NxVrs4mPEZ6WizuNgPUmiUHQhGhsrzOECLIkR001FhQ=;
 b=NQwqGWyv9/phlhNlb0MN3jWmBcdlQ1D5NTLuT0RnVTvOA70rSGJWnAgjaszLJuYN4lTkzpSI6iZQwO0vXq9+R+1mWOyKoYMnGxHGtjKSmgCf1q5ScFWN+qaSRZeFqsjiOPOzdFI+7cVOeqV5TLVconcylmMEe6paTN1B7B/zNUA76y5PusQBTp3bc8/XCOehyzc5skOZshi8uUwF5wIxgAuyFv9Aj2mGHQHHgmVR+ttUAxHfWz5V3D/7recInpLe/Pv2xjXauoBjI5ksJieOXIwl2sTXWD2t2neUriNoi9f/GxDq2qusGyt+aNrlnLz3Z/QThUW4WGVH7xEJ6OZZeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by BY1PR11MB8128.namprd11.prod.outlook.com (2603:10b6:a03:52c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 23:18:50 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 23:18:50 +0000
Date: Tue, 22 Dec 2026 15:18:48 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: Daniel Charles <daniel.charles@intel.com>,
	<intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v7 2/3] drm/xe: Disable scheduling early on FD close to
 avoid CAT error cascade
Message-ID: <aysFWKIKn/Zjtt5A@gsse-cloud1.jf.intel.com>
References: <20261209015854.144585-1-daniel.charles@intel.com>
 <20261209015854.144585-3-daniel.charles@intel.com>
 <sashiko-outbox-257888@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257888@kernel.org>
X-ClientProxiedBy: MW4PR03CA0146.namprd03.prod.outlook.com
 (2603:10b6:303:8c::31) To CO1PR11MB4787.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|BY1PR11MB8128:EE_
X-MS-Office365-Filtering-Correlation-Id: 74cf80fb-99cf-494d-30f6-08df6081f000
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|6133799003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|4143699003|11063799006|5023799004|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: KOrDlHCssIWMVOMZNsnAl7MWH0zH2gOnGb6MumwxO8wYF6p9vQuImNR0+QLHUyATG/2UP9Xlwe9/isGnDOlo6dvBeBTYgzQwQi7vFt5L76em7SVx3G1+kCcKhHWxoJ+hZwNECLJ+p9Wi3MMKUlhCA0rBCaCBfI3SyE9yCieq3V4DTLigeTHYLcQXDzsLS5Jr5c5vaodlIJUZra6x9zBApm7KeGKd000PJx5tych+b/ntnXTeE4/lFepA6g4Yfv/KvoFq3OLJn2qzXdcqXI90HCMjar3sXHjTFUdE2cJNvVFySFQ/h/7BsavXKBfCI9B5KLMOj2XRi+66ES5dmN07xTvI7HANFtbRHuj1a4v6qpDOhK5EcSFRYgsN5YsK1iT8jyPqPIW1QBIt/rsZaevOfIRXndNDaPLg0j2HCoJEJ0P0rx1+Qsa0jCpeGujRkk1rg0o5h5SqaX8Xp7t99L+XjyAdMIKim8yLV0RDs8ad00cknWoqhp6ceN75zrG4vMskSp9b35l/IJ1V+oW2SZdcnmEHkl8hYWL2tYir7dmyMpH7pF15d65f0+VhP1qNoPsptE2B39adjQCzpThy9sueDXlYlCcbSp4KLWD4eIp19WY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(6133799003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(4143699003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?4AUZJhn9AAgjOFeApmT1QERRG4b/babz0uPdrYNB2bP8gtM0rHyb3pB0vJ?=
 =?iso-8859-1?Q?PowIrxbZ5NyU9rT14vUnAJ5//5zgBrcOn9XkHmeabBMRkghh3elLLnVHsl?=
 =?iso-8859-1?Q?r/Y0dDkVWZFbcofj8jUlCE/PU8UDX4fAfty/eZlVFTX7pSUoLzHVJnldfz?=
 =?iso-8859-1?Q?mlyBU5e85PPCsmclIU+K4S4Lvi1Y/cEmYodKSOVQiqdw/wywnrqBrLVV2K?=
 =?iso-8859-1?Q?mZ5bDvUHMoFUfspRctmzTfnNplK8cTQKN7IO0uLB4BAm8YhqjqWcUHVUTm?=
 =?iso-8859-1?Q?BaCJ7JXKut+/nCeJ+ZjjuNICeBX0xDHlLb/18BPoBK2NSEuluYu9MFZD2F?=
 =?iso-8859-1?Q?VJs4GBwTpOZFyFLDTxvwSByXE5+xZ2WB/KCqz/jXJKXvtJneYMNd/lK/iw?=
 =?iso-8859-1?Q?J/tdB9PpI/BdTZ4Yb6WEMW34TY9MUoWZX0VXm90RRhT9gFGqc9rjXmBcUr?=
 =?iso-8859-1?Q?e8sJDnwjVoSu1bii4ZObuof+RSdSyXKIbTbL5yVNPRpFrGQ/J/5CJ2WENN?=
 =?iso-8859-1?Q?DX6EPwlEbZcbL9a9rzojNs1ai4r5EXSo7C3ZsBTvHpxa0A+mZP7ayDlB9Q?=
 =?iso-8859-1?Q?gmfoYjileD8RlVepfPO305fukYZZaX9Wsc7KJWfcgZYuKkymjn2POGGkAb?=
 =?iso-8859-1?Q?oJO8vtep0x8HfTXXBJvVPx7moy6Aof1/MXuUGvfiLsPM+pwidezqVm9bRy?=
 =?iso-8859-1?Q?T8BP0YwNKX7nEghdaWjpAxaF9jp0iljc25vCagcWpQMVZV+Mn1Z/jP+iJU?=
 =?iso-8859-1?Q?IwgNFgfi01muPLNmYs5124hNv1TcTCtmlT/i4P5JgimcTF8MMpol27734r?=
 =?iso-8859-1?Q?9htUXk8sGelPQ9C1F827sOJrsgw7mDuXN4bZ8OKaClGC8iFJuPEHTbE7pm?=
 =?iso-8859-1?Q?DuRbzAJO49vrM75m9KvWrLFJGs+a7ZEJlIAZn7w2yMNH6fgbrSWJzlYWJd?=
 =?iso-8859-1?Q?COPmpfUH2ZQmqf5tYqSWftyvh/YGajc1DVZhcADjA1yZpe2bAXgXiktFnD?=
 =?iso-8859-1?Q?TSkOvv4UIw3hUOYzKRaN47vLKbTwwQPiZ5rKqC6lKDi1h1UGomnBu05etM?=
 =?iso-8859-1?Q?nwLKtL4a/KhBQqJv3rejGoN383zQ5Asny6S1i3pIJvLln2TeRYlILEu32/?=
 =?iso-8859-1?Q?SZPqPosefoJkz7xqmjOlrQnJaaUaoWL/ZJYXfWl9JLBhVwbafHVk/zg5w0?=
 =?iso-8859-1?Q?ysbp2oc590pmWFccMuPTCTJxpvgDw5TjWXL7+HZwAU4E9Xsk4s+h3WPKvJ?=
 =?iso-8859-1?Q?to/v1+v38uGlvwJ2TVVz3QMRD1X8AiQYCbE/F5a7C1C7X5qExCPmBraui0?=
 =?iso-8859-1?Q?bNlUdeBTL4PxAHJ8SXegD0uM2X0/6XslayP4jEKvZ78quMlzf1D6LNQorV?=
 =?iso-8859-1?Q?qtIZJwtzXiGIeLz5nVdBLxJFrhhsS1obJ8eZWwrlBDUJCQ5wrc/IHs1c1o?=
 =?iso-8859-1?Q?oYZS7kQ64kHEbghKyqure23bhf9svvWgovktDMFpkz8E7buJE8eGgcvmpu?=
 =?iso-8859-1?Q?CuIfN3wij7z0dhmfZfkT2yhU+37gx51ohnAj8W0mU1IhwtLsCy+mpkR/4y?=
 =?iso-8859-1?Q?k8KULpsah41dh2J1qyJv3tV7LSzEvdnLloQ6nkdk6QvXniYTdQHSE0HjBl?=
 =?iso-8859-1?Q?BD0kUjlVz1i9DsQQTCe6bEJVM92pSR+WUJuUVhuoaku8AH2Cq1weuL8QwF?=
 =?iso-8859-1?Q?Ypi2FvI3Q8Z54vHkKLJ6LTOtQlAzl0QbxbwvhYYDWRxJrNLqSbdOLym/TN?=
 =?iso-8859-1?Q?3CM144ULN7fanOcFG+2+pAfsd70NSTMcSBSaN8uw/z1aoS0qqPZQ26GRPM?=
 =?iso-8859-1?Q?AyQFgDHqQMloHQRbAkKpVTF4ridwCrE=3D?=
X-Exchange-RoutingPolicyChecked: ik3L+EF6VCuv/1ZX2KvipgWZq8OyXpJVJiZ/Cmre12UqXO/zRUvosMYRQ22/az31p/svQNMoS2/iC6nAjeY7CXbBykJIWnwA8O2nc8cLMwRX7OKtkHGwnE0W/Sp2n7DkipC91W2ptwydZOxyng3pArSmcDdCwb7i0T78oeoWhxZcWA2OhM57SiMCoWH89aunBUfDRaeoo9gkMke0buufjtU6eQlA3b9aI/ALCNYPuJBKV9/zkOzshRR9MIER2vHpkmbbWQSIUmdNlxrNgoFDkM3eWKkEXAxIupuKZ9IYVH0vAnGiEKfFV6VOfMPvcEKC6WQaQ+KculI5emfTx7H0vA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 74cf80fb-99cf-494d-30f6-08df6081f000
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 23:18:50.6801
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zp8/rPd4FOxjsZLOtSmyE0pz1D0D5d9TDFeunRz4fc03mz2vYRBTvRQ4JHFnrzWZXTowaTCmLWSFMrihSf4ERA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8128
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 02:28:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Critical] drm/xe: killing multi-queue secondary disables live primary
>   scheduling

This is valid and needs to be fixed, at least when a kill is triggered
from xe_exec_queue_destroy_ioctl.

The current semantics for multi-q when a kill is issued via
xe_exec_queue_destroy_ioctl are that if any jobs on the queue have
unsignaled fences, the entire multi-q group is torn down in the TDR.

We almost match these semantics by bailing out of
__guc_exec_queue_process_msg_kill if !kref_read(q), but that check is
racy for two reasons:

1. xe_exec_queue_put in xe_exec_queue_destroy_ioctl could occur after
__guc_exec_queue_process_msg_kill if execution is interrupted in
xe_exec_queue_destroy_ioctl.

2. Jobs signaling != jobs getting freed and dropping the refcount on the
queue. For example, userspace could wait for the queue to become idle
and still encounter a non-zero refcount, accidentally killing the entire
multi-q group.

We could solve 1 by looking at q->job_cnt. However, 2 is trickier, as
job_cnt is still tied to when a job is freed, not when its fence
signals.

I'm not exactly sure what the solution is here, but maybe we should only
issue a KILL message if the source of the kill is file closure. Then
this entire problem goes away, as in that case we always want to kill
the entire group and don't have to worry about the semantics of
xe_exec_queue_destroy_ioctl.

I also think the entire point of this series is to avoid incurring GPU
page faults if a file is accidentally closed (app segfaults, Ctrl-C on
an app, etc.). Any well-behaved app should have everything idle when
tearing down resources and thus shouldn't trigger GPU page faults.

So maybe we add a bool to xe_exec_queue_kill/->kill vfunc that indicates
the file is closing and triggers an immediate kill?

> - [High] drm/xe: pause abort calls guc_exec_queue_kill() on
>   zero-refcount queues

Also valid, probably just drop the assert or if add a bool to
guc_exec_queue_kill, pause abort would call version which doesn't issue
a KILL message, thus wouldn't have this assert in that code path.

> - [High] drm/xe: killing multi-queue primary disables group without
>   group cleanup

Yea, we need a group cleanup if __guc_exec_queue_process_msg_kill
issues group disable in the existing patch.

This probably goes away if a KILL message is only send from file close
though.

> - [High] drm/xe: async disable_scheduling() in kill msg races with
>   suspend

This is probably valid but preexisting.

> - [Medium] drm/xe: fixed 5s kill wait ignores preempt_timeout_us scaling

Himal is working on fixing this one, known issue in GuC backend.

> - [Medium] drm/xe: redundant disable_scheduling() in
>   guc_exec_queue_timedout_job()

This is somewhat by design, mostly harmless but we could tweak this a
bit in a follow up.

> - [Low] drm/xe: guc_exec_queue_kill() violates runtime PM on
>   page-offline path

Preexisting and out of scope.

Matt

> --
> 
> commit 471f63d5e0671d52ef6d450da88ad6b783d386dc
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Disable scheduling early on FD close to avoid CAT error cascade
> 
> This commit adds a KILL static scheduler message queued from
> guc_exec_queue_kill() to disable GuC scheduling early instead of waiting for
> the serialized TDR path.  It also allows killed queues to pass the state
> assertion in guc_exec_queue_run_job().
> 
> > diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> > index bf04a6b186d15..6c938aa4e1545 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> > +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> 
> [ ... ]
> 
> > @@ -2092,12 +2093,45 @@ static void __guc_exec_queue_process_msg_cgp_sync(struct xe_sched_msg *msg,
> >  		guc_exec_queue_send_cgp_sync(q, 0);
> >  }
> >  
> > +static void __guc_exec_queue_process_msg_kill(struct xe_sched_msg *msg,
> > +					      bool bound)
> > +{
> > +	struct xe_exec_queue *q = msg->private_data;
> > +	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
> > +	struct xe_guc *guc = exec_queue_to_guc(primary);
> > +	int ret;
> > +
> > +	/* At zero references, the queued CLEANUP message handles disabling. */
> > +	if (!kref_read(&q->refcount) || !bound || exec_queue_wedged(q))
> > +		return;
> > +
> > +	ret = wait_event_timeout(guc->ct.wq,
> > +				 (!exec_queue_pending_enable(primary) &&
> > +				  !exec_queue_pending_disable(primary)) ||
> > +				 xe_guc_read_stopped(guc) ||
> > +				 vf_recovery(guc), HZ * 5);
> > +	if (!ret && !vf_recovery(guc)) {
> > +		xe_gt_warn(primary->gt, "Pending enable/disable failed to respond on kill, guc_id=%d\n",
> > +			   primary->guc->id);
> > +		xe_gt_reset_async(primary->gt);
> > +		xe_sched_tdr_queue_imm(&q->guc->sched);
> > +		return;
> > +	}
> 
> [Severity: Medium]
> Can this fixed 5-second wait trigger a spurious GT reset when
> preempt_timeout_us is configured above 5 seconds?
> 
> __guc_exec_queue_process_msg_suspend() calls disable_scheduling(q, false),
> which honors the sysfs-configurable preempt_timeout_us (up to 10 seconds,
> XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX).  Unlike guc_exec_queue_wait_suspend_done(),
> this wait does not add
> usecs_to_jiffies(READ_ONCE(primary->sched_props.preempt_timeout_us)) to the
> 5-second base timeout, so a kill arriving during a legitimate suspend
> preemption can time out and invoke xe_gt_reset_async(primary->gt).
> 
> > +
> > +	if (xe_guc_read_stopped(guc) || vf_recovery(guc))
> > +		return;
> > +
> > +	if (exec_queue_enabled(primary))
> > +		disable_scheduling(primary, true);
> > +}
> 
> [Severity: Critical]
> When a multi-queue secondary queue is destroyed via
> xe_exec_queue_destroy_ioctl(), does this disable scheduling on the live,
> non-killed primary queue?
> 
> In __guc_exec_queue_process_msg_kill(), resolving q to primary via
> xe_exec_queue_multi_queue_primary(q) and calling disable_scheduling(primary,
> true) clears EXEC_QUEUE_STATE_ENABLED on the healthy primary while
> EXEC_QUEUE_STATE_PENDING_DISABLE is still in flight.  On an LR VM, a
> concurrent SUSPEND on primary in __guc_exec_queue_process_msg_suspend() sees
> !exec_queue_enabled(primary), skips waiting for GuC preemption, and
> immediately calls suspend_fence_signal(primary), causing
> preempt_fence_work_func() to signal the preemption dma_fence while the GPU is
> still executing DMA against backing pages being evicted (use-after-free).
> 
> On non-LR groups, disabling primary also stalls active primary and sibling
> secondary workloads until TDR falsely bans the group, and can trip
> xe_gt_assert() in guc_exec_queue_run_job() or send GUC_CONTEXT_ENABLE while
> DISABLE is still in flight.  This path also checks exec_queue_wedged(q)
> instead of primary, and if q's refcount drops to zero while sleeping in
> wait_event_timeout(), xe_guc_exec_queue_group_stop() skips stopping q's
> scheduler, allowing a concurrent disable_scheduling(primary, ...) race with
> primary TDR.
> 
> [Severity: High]
> Does returning immediately from disable_scheduling(primary, true) while
> EXEC_QUEUE_STATE_PENDING_DISABLE is still set race with SUSPEND and
> handle_sched_done()?
> 
> guc_exec_queue_suspend() checks exec_queue_killed_or_banned_or_wedged(q)
> without holding sched->msg_lock, so STATIC_MSG_SUSPEND can be queued right
> behind STATIC_MSG_KILL on sched->msgs (and on a multi-queue primary, SUSPEND
> can be queued legitimately while a secondary's KILL disable is in flight).
> Because __guc_exec_queue_process_msg_kill() does not wait for SCHED_DONE(0),
> __guc_exec_queue_process_msg_suspend() runs next on submit_wq concurrently
> with handle_sched_done() on ct->g2h_wq:
> 
> submit_wq                           ct->g2h_wq
> __guc_exec_queue_process_msg_kill()
>   disable_scheduling(primary, true)
>     clear ENABLED, set PENDING_DISABLE
> __guc_exec_queue_process_msg_suspend()
>   /* !ENABLED, so skips pending wait */
>   set_exec_queue_suspended(q)
>                                     handle_sched_done()
>                                       xe_sched_msg_lock()
>                                       suspend_pending && suspended
>                                       clear PENDING_DISABLE
>                                       suspend_fence_signal(q)
>   suspend_fence_signal(q)           <-- trips assert(suspend_pending)
> 
> Both paths can call suspend_fence_signal(q), tripping
> xe_gt_assert(guc_to_gt(guc), q->guc->suspend_pending).  On a live primary,
> this also lets suspend_wait() return before GuC finishes preempting hardware,
> and during SR-IOV VF migration recovery
> guc_exec_queue_revert_pending_state_change() misattributes the in-flight
> PENDING_DISABLE + SUSPENDED state and queues a spurious SUSPEND replay.
> 
> [ ... ]
> 
> >  static void guc_exec_queue_kill(struct xe_exec_queue *q)
> >  {
> > +	struct xe_sched_msg *msg = q->guc->static_msgs + STATIC_MSG_KILL;
> > +
> > +	xe_gt_assert(q->gt, kref_read(&q->refcount));
> 
> [Severity: High]
> Can xe_guc_submit_pause_abort() reach guc_exec_queue_kill() with
> q->refcount == 0?
> 
> An exec queue remains in guc->submission_state.exec_queue_lookup at zero
> refcount until guc_exec_queue_fini() -> release_guc_id() acquires
> guc->submission_state.lock (for example, guc_submit_fini() drops the wedge
> refcount via xe_exec_queue_put(q) immediately before calling
> xe_guc_submit_pause_abort()).  Because xe_guc_submit_pause_abort() does not
> check kref_read(&q->refcount) or take a reference, it trips the new
> xe_gt_assert(q->gt, kref_read(&q->refcount)).
> 
> For a non-wedged zero-refcount queue, guc_exec_queue_kill() also enqueues
> STATIC_MSG_KILL with a runtime PM reference (MSG_PM_REF) that is permanently
> leaked when guc_exec_queue_fini() -> xe_sched_fini() cancels work_process_msg
> without draining sched->msgs, preventing runtime suspend.
> 
> [ ... ]
> 
> > +	if (!exec_queue_wedged(q)) {
> > +		struct xe_gpu_scheduler *sched = &q->guc->sched;
> > +
> > +		xe_sched_msg_lock(sched);
> > +		guc_exec_queue_try_add_msg(q, msg, KILL);
> > +		xe_sched_msg_unlock(sched);
> > +	}
> > +
> >  	xe_guc_exec_queue_trigger_cleanup(q);
> >  }
> 
> [Severity: High]
> When an idle multi-queue primary is destroyed while secondary queues have
> in-flight jobs, does this disable the group's shared GuC context without
> triggering group cleanup?
> 
> Each secondary holds a reference on primary from
> xe_exec_queue_group_validate(), so kref_read(&primary->refcount) stays
> non-zero and __guc_exec_queue_process_msg_kill() calls
> disable_scheduling(primary, true).  If primary's pending_list is empty,
> xe_guc_exec_queue_trigger_cleanup(primary) is a no-op, so group->banned is
> never set and secondary queues are never cleaned up; LR secondary jobs hang
> indefinitely and non-LR secondary jobs hit normal job timeout in
> guc_exec_queue_timedout_job() with skip_timeout_check == false, causing
> false GPU hang reports and spurious GT resets.
> 
> [Severity: Medium]
> Does queuing STATIC_MSG_KILL immediately before
> xe_guc_exec_queue_trigger_cleanup() cause guc_exec_queue_timedout_job() to
> issue a redundant second disable_scheduling() on every active queue teardown?
> 
> When KILL runs disable_scheduling(primary, true) before TDR cancels
> work_process_msg, guc_exec_queue_timedout_job() enters the
> (exec_queue_enabled(primary) || exec_queue_pending_disable(primary)) block,
> waits for KILL's SCHED_DONE(0) to clear pending_disable, and then
> unconditionally calls disable_scheduling(primary, skip_timeout_check) again
> even though exec_queue_enabled(primary) is already false.  This sends a
> redundant second H2G pair and blocks the GT-global gt->ordered_wq in a second
> wait_event_timeout(); guarding that call with if (exec_queue_enabled(primary))
> avoids the extra round-trip.
> 
> [Severity: Low]
> Does calling guc_exec_queue_try_add_msg(q, msg, KILL) ->
> xe_pm_runtime_get_noresume(xe) here break callers of xe_exec_queue_kill()
> that do not hold an outer runtime PM reference?
> 
> On XE_CRESCENTISLAND PF during D3hot runtime suspend,
> inject_mempage_offline_trigger() -> xe_ttm_vram_handle_addr_fault() ->
> xe_ttm_vram_purge_page() calls xe_exec_queue_kill() on an idle non-LR exec
> queue's LRC BO without runtime PM protection.  This triggers
> drm_WARN("Missing outer runtime PM protection") in
> xe_pm_runtime_get_noresume() and bumps usage_count while the device remains
> RPM_SUSPENDED and the stopped scheduler leaves the KILL message queued until
> a later resume.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209015854.144585-1-daniel.charles@intel.com?part=2
