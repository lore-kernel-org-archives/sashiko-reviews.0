Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960089;
	b=MDXbGzVTa3ZXHTAh4gabzlDvI1bn0iVximGFB8XIo2pHjnZLcqiGpjdgxXqNb+TXddz2
	 FwUJZQf8KbbR0HAB0rKlEoYpsj7zpP8FdSiOszOfwer8cmZUzxRgQtOatPk1KmNqJZ6BY
	 wAMtXji1K99aBLwypCXZd5AZX0OmTjvG2I9CAjrZOeWA3YtN4Y+yZhRZ6f2qzIJAWCi91
	 hdFpKFFfmNrCW8Z2bw8e7+NTIi9MDzqk/lIsPGTK4ruQ3DHY8q2352bl1E2P/3SepnJf+
	 rPynEG3wjauNdlxaimJBT/+7qvvabJMI2gHwkB1T5fpVajC/fNzXOQHPGrGJkevo5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960089;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1s70dHEnAcgQ6wNWEPo8wI3hr1hYZLAQ3/LyB5XVTPQ=;
	b=wNMPmbIpUcGw8aJ5wy00de1cmuwTW2xyUsjj2XEazF9re1R6KcOLhCnJGdbz83nicR8z
	 pLFw3ned2RL5KMMDnBHHmG9mOU5r7VgOAb2xLknxPPycz4DH2g9vLJp424rDvHzkfjUs9
	 W1NHS27vnnYdEDs3v7CkduUafsQLYi2Q10/U4uAZ7Ra2LiLn8v+eyycYe7MQFbLKDN0FH
	 fx67YQiORTS3xAjA2loqlkG8V55qxs+JPN4Tpjcy/j8Vj72Qg9OcuYbGdZY/B4iP8o4aN
	 DJ6smgXgkoEqF7Cxh8nrungh+jc0PXRFnO3TpYy+IQnLv+MU66ipm+aiExKM1A8QHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iejkXCKz;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982B1606A33B
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982B1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iejkXCKz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797960089; x=1829496089;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=1s70dHEnAcgQ6wNWEPo8wI3hr1hYZLAQ3/LyB5XVTPQ=;
  b=iejkXCKzBn9XiJPqf6OlS27pUd+eToMwy1AfHaK2WfRmSpyWIs3sazYK
   uDq3jNXLxHlWCEzEvuOqQxb22jeT9KilRhbkASGe/84nAul2+Z199u4M2
   mo+jaxMp6TfWeBup8oCEAVjDwbScblwYiONf1mss7fPmqAZ5RdnoJZTXR
   qjYZAS/4IKJd3xuTWPnwf6t2W/lyOgDyKbWXIPTKACC3ks6vrZ0s7qNER
   JV/aewVCcwXLJa7+639T7E+l9FLd5pHuWrybDjN3NGjHYH1ydK607NTFf
   HmF9HSrDmsY1hj+lsZnAkNF6qWvXGqi4wmus9nMcT16vT7SYJ5hig8nhn
   A==;
X-CSE-ConnectionGUID: JZNdcCx2Ra+JLAZu/dZV0g==
X-CSE-MsgGUID: 9MhhSp1XTbiO/Ngnwh6rjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093197"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7093197"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:21:24 -0800
X-CSE-ConnectionGUID: MPZ4jyrFQAqpUukeolJc3w==
X-CSE-MsgGUID: x4lOkdSqQquJF14vYXNqjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19805643"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113]) ([10.94.249.113])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:21:23 -0800
Message-ID: <aa49a120-b908-4818-8df7-8c852f59a1d9@linux.intel.com>
Date: Tue, 22 Dec 2026 18:21:16 +0100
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
Subject: Re: [PATCH iwl-next v7 01/13] ice: fix aRFS being disabled by a
 rejected ntuple rule
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-2-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277875@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277875@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 18.12.2026 15:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: delayed fdir_perfect_fltr clear widens aRFS race in
>   ice_fdir_rem_flow()
> --
> 
> commit 6060720aafdbaa3cd19f4ffa0fe9a118bab8caf1
> Author: Marcin Szycik <marcin.szycik@linux.intel.com>
> 
> ice: fix aRFS being disabled by a rejected ntuple rule
> 
> This commit moves ice_cfg_fdir_xtrct_seq() in ice_add_ntuple_ethtool()
> under fdir_fltr_lock after the location, capacity, and duplicate checks.
> It also defers updating hw->fdir_perfect_fltr until after
> ice_fdir_set_hw_fltr_rule() succeeds or returns -EEXIST, and clears the
> bit in ice_fdir_rem_flow().
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> index 8805f0efe9773..4ed1889a877d8 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> @@ -400,6 +400,7 @@ ice_fdir_rem_flow(struct ice_hw *hw, enum ice_block blk,
>>  		prof->fdir_seg[tun] = NULL;
>>  	}
>>  	prof->cnt = 0;
>> +	clear_bit(flow, hw->fdir_perfect_fltr);
>>  }
> 
> [Severity: Medium]
> Can clearing hw->fdir_perfect_fltr at the end of ice_fdir_rem_flow()
> widen a race with softirq aRFS steering?
> 
> Because ice_cfg_fdir_xtrct_seq() now defers assign_bit() until after
> ice_fdir_set_hw_fltr_rule(), replacing a default 4-tuple input set with a
> non-perfect rule leaves hw->fdir_perfect_fltr set while
> ice_fdir_erase_flow_from_hw() sleeps on AdminQ calls:
> 
> CPU0 (ethtool -N)               CPU1 (<softirq> / kworker)
> ice_cfg_fdir_xtrct_seq()
>   ice_fdir_set_hw_fltr_rule()
>     ice_fdir_rem_flow()
>       ice_fdir_erase_flow_from_hw()
>         [sleeps in AdminQ]
>                                 ice_rx_flow_steer()
>                                   ice_arfs_is_perfect_flow_set() == true
>                                   queue 4-tuple aRFS entry
>       clear_bit(flow, ...)
>     install non-perfect profile
>                                 ice_sync_arfs_fltrs()
>                                   ice_arfs_add_flow_rules()
>                                     ice_fdir_write_fltr() <-- wrong profile
> 
> ice_sync_arfs_fltrs() neither holds hw->fdir_fltr_lock nor re-checks
> hw->fdir_perfect_fltr, so it programs the queued 4-tuple aRFS rule against
> the newly installed non-perfect profile.  Traffic matching the reduced key
> is then mis-steered to the aRFS queue and the active aRFS filter count
> remains non-zero after hw->fdir_perfect_fltr is cleared.
> 
> Moving clear_bit(flow, hw->fdir_perfect_fltr) before
> ice_fdir_erase_flow_from_hw() would stop ice_rx_flow_steer() from
> observing the flow as perfect during profile teardown.

Valid. with assign_bit() deferred until after ice_fdir_set_hw_fltr_rule(), the
bit stays set across the sleeping teardown in ice_fdir_erase_flow_from_hw(),
whereas before this patch it was already clear at that point. Nothing in the
teardown path reads the bit, so moving the clear_bit() to the top of
ice_fdir_rem_flow() (after the !prof early return) is safe and keeps the intent
of the current change.

However, I don't think the issue is significant enough to respin the whole
series. Will fix if there are more versions.

The remaining part of the race (entries queued before the clear, and re-queued
entries written later by ice_sync_arfs_fltrs() without a re-check) is
independent of where the bit is cleared and predates this series. Closing it
needs aRFS/FDir serialization and is out of scope here.

Marcin
