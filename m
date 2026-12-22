Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960100;
	b=hikbD3F9lng+JOb3LSYd1nqK6QTZoS/jMgdMAN+pN351Axy0C0SSkk8MCg36R+f5NpeO
	 dbt5MwGxWqcU/iOF3hj+hTL0mVBSEplob4LHWvX8+npzyvw1jgNDBL3AeB6RcXlera1d4
	 kPsSJ6bODBT13C7jQI2Dc8xswRkNd+KXMgH0D73KiCOVGUyubPcKjCD7Dh6u6vvGOqzev
	 PwNhuStOQrzKG+TxjUIMwyhpRAmncb4bvkUIQwKtYwoS6ZOBgN0LbJmmk9hfZGvtOwgPa
	 KYQv2nDO1yCY4KdR3tg1oA9O7O//7PTnK6GaCeVWFG+nQCyFADbML1CqNTb5ZnNHVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960100;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=y90t1mjL2LsxAXHD0glCOmRujySaJ+6XZo3IZOaDCZk=;
	b=2q6RpAC5HkQqvh3xbazZLqKFUO07MhgxMEjIlnwYfsPqCd/8hb6xseiXBPSJYwuhECHr
	 dRYFQATapL4ZCrt/zB1NGi20TAlsgFnTU2vlQzcaKXQQtmNE5luKbR5FT7PYFNBgURz7C
	 mo6HhiV0eidYnpIt7fNvYjCuDV5rnShjbPMERLhgJFUxu9xbUbaTJZJY1nIHBK7P7ZGOg
	 SRLmvGu9/xmXEXammB9nXTusWjWTYQm0F2GvS7mKTnuVu+myZr/qxzhNEsM309mjS0yYl
	 iWv7nQGmVbY5kXuw6qXHyBse7t+Jbo757ay0vzvISW20gyKTX7mGHDbq7kfUryHxAag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JpCMGCYc;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC37606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC37606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JpCMGCYc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797960100; x=1829496100;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=y90t1mjL2LsxAXHD0glCOmRujySaJ+6XZo3IZOaDCZk=;
  b=JpCMGCYcsrvN/6dnqyPVdqzalh8yfnWxHp4jN1qeFNAr6BobLgtdGq8S
   NMFViReoyErKdU8Jx5swpycd0sUm14iTUVuEza+CVPo4z8IRFAy+QyvYZ
   zFn9nGiLo57Kvmz7lFU+OUXHXYTuKwL/09rpyJzPGkFA3BdvwlmaL0zNE
   A6kD2Kx0CQKd0Je7jH2dLvw667y41Nsw8300mBZZWlgxu0tkI7SCKVrEw
   OO3Fp7jvINPgR7XxTmjcMx808+NSrZxTTgZkxj0r63Nvm38j28E9uZOVZ
   veuwhE1Pb62Fn6/sDgB7QuDQZH+U6zY4KGdhjLF2X3bP2QYGsMAb9xhvu
   g==;
X-CSE-ConnectionGUID: TJ7PFDW0R+u8v/yxK51YCA==
X-CSE-MsgGUID: zY/B/U4hTrKCXfQ5cgIF0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093223"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7093223"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:21:40 -0800
X-CSE-ConnectionGUID: NNBuIvY7RnG376q4tM2+Yg==
X-CSE-MsgGUID: avP18aH4SKiYghTwPwGVfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19805678"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113]) ([10.94.249.113])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:21:39 -0800
Message-ID: <5a1e1c13-3845-48d1-bc82-8d747fd5c849@linux.intel.com>
Date: Tue, 22 Dec 2026 18:21:38 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 09/13] ice: create ACL entry
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-10-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277890@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277890@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 18.12.2026 15:19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: shared ACL HW prof_id clobbered by
>   ice_flow_acl_set_xtrct_seq()
> --
> 
> commit 9c15359ad80654bc82b22e2924e0fe3b79aa2155
> Author: Real Valiquette <real.valiquette@intel.com>
> 
> ice: create ACL entry
> 
> This patch adds software formatting for ACL flow entries and actions, and
> programs the hardware ACL profile extraction sequence and PF scenario
> association.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
>> index 9047860f1be04..1ba284f6a5552 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c
> 
> [ ... ]
> 
>> +static int ice_flow_acl_set_xtrct_seq(struct ice_hw *hw,
>> +				      struct ice_flow_prof *prof)
>> +{
>> +	struct ice_aqc_acl_prof_generic_frmt buf = {};
>> +	struct ice_flow_fld_info *info;
>> +	u8 prof_id = 0;
>> +	int err;
>> +
>> +	err = ice_flow_get_hw_prof(hw, ICE_BLK_ACL, prof->id, &prof_id);
>> +	if (err)
>> +		return err;
>> +
>> +	/* ACL HW profile IDs are allocated as dedicated resources, so this
>> +	 * PF is the only legitimate user of prof_id. Any other PF's scenario
>> +	 * slot still set in the profile is stale (e.g. left behind when that
>> +	 * PF was reset and FW released the ID) and the extraction sequence
>> +	 * may describe that PF's old layout, so always program this
>> +	 * profile's extraction sequence and invalidate all other slots.
>> +	 * Hold the change lock so this does not interleave with a sibling
>> +	 * PF's query-modify-program of the same device-wide table entry.
>> +	 */
> 
> [ ... ]
> 
>> +	memset(&buf.pf_scenario_num[0], ICE_ACL_INVALID_SCEN,
>> +	       ICE_AQC_ACL_PROF_PF_SCEN_NUM_ELEMS);
>> +
>> +	/* Update the current PF */
>> +	buf.pf_scenario_num[hw->pf_id] = (u8)prof->cfg.scen->id;
>> +	err = ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);
> 
> [Severity: Medium]
> Can prof_id actually be shared across PFs here, causing this memset() to
> clobber sibling PFs' scenario slots?
> 
> ice_add_prof() calls ice_find_prof_id_with_mask() before ice_alloc_prof_id(),
> and only ICE_BLK_FD is excluded from profile reuse:
> 
> drivers/net/ethernet/intel/ice/ice_flex_pipe.c:ice_find_prof_id_with_mask() {
>     ...
> 	if (blk == ICE_BLK_FD)
> 		return -ENOENT;
>     ...
> }
> 
> For ICE_BLK_ACL, ice_fill_tbl() populates hw->blk[ICE_BLK_ACL].es.t from
> the DDP package's ICE_SID_FLD_VEC_ACL section identically on every PF.  If
> an ACL profile matches one of those preloaded entries, ice_add_prof() reuses
> that prof_id instead of allocating a dedicated one, so invalidating all
> other slots in buf.pf_scenario_num[] breaks active ACL rules on sibling PFs.
> 
> On teardown, ice_flow_rem_prof_sync() also calls ice_flow_acl_disassoc_scen()
> before ice_rem_prof() checks es.ref_count[prof_id], clearing the PF's
> scenario slot while another profile on the same PF still shares prof_id.
> When es.ref_count[prof_id] drops to zero on a DDP-reused ID,
> ice_prof_dec_ref() then zeroes es.t and calls ice_free_prof_id() on an ID
> that was never allocated.
> 
> Excluding ICE_BLK_ACL alongside ICE_BLK_FD in ice_find_prof_id_with_mask()
> would ensure every ACL profile gets a dedicated HW profile ID.

Invalid. ACL HW profile ID being reused across PFs via
ice_find_prof_id_with_mask()) cannot happen.

ACL HW profile IDs come from ice_alloc_prof_id(), which always requests a
dedicated resource, so firmware hands each ID to exactly one PF.
ice_find_prof_id_with_mask() only searches this PF's SW copy of the ES table,
which holds the DDP-seeded entries plus this PF's own allocations, never a
sibling's.

In all packages, the ACL field-vector section (ICE_SID_FLD_VEC_ACL) holds no
usable entries: every word is ICE_PROT_INVALID/0x1ff. Every ACL extraction
sequence built here contains at least the IPv4 source/destination address words
(ICE_PROT_IPV4_OF_OR_S), so neither a package entry nor a zeroed entry can ever
match it, and ice_add_prof() always allocates a new ID.

The four supported ACL flow types (tcp4/udp4/sctp4/ip4) have distinct field
vectors, so a HW profile is not shared even within one PF: its ref_count is
always 1, and ice_flow_acl_disassoc_scen() before ice_rem_prof() removes the
only user. ice_prof_dec_ref() therefore only frees an ID that
ice_alloc_prof_id() handed out. The same flow types on two PFs of one device
have disjoint HW profile IDs.

Marcin
