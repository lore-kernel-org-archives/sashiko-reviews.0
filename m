Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602635;
	b=03lrMdrP/tWZGkDVdKLfEpLw+3kV0GZ1ralcZVNHHV168/A9RPKEGpk0QYnY5+mOOXSP
	 7glwFL9ST8SCYyINxnqhiZnxf2PCk/ZPU3XgH/mXo2FWjjfEpIZm6Cu7aqjvUGIjhenKj
	 D7KmL0gYsRV9xEKCz4b/DJEAUh8vCPEQiT9U43dCCUq2+quBFzHnoum+aHUD2FxT1OIGi
	 jivWcfMoQxidPCkjNnUW2PJv8taodzManNKDMrjjSg9cAR2oN5Xgtr//kjvz/jvrpSDH8
	 f1jbLZ/PWZA+4QF1DDKUA5TTWiQWs0TXpPwE9Uif1d/dpBsbr941Oy7XlJtmbx6bi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602635;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6fQjcVE424fELwzI9fFuTKmulCNGDiEGZ0JF3KJp6JI=;
	b=fV5fSyiZ4rifut3detrWGO0sOVazSofHTHSpCh7+lOXACeuXJf06YLiw/Nd0lVopApqz
	 +O3eaHel4kc+m09ie3ZlsseLSD1hG4kX1g2ZqHJB6zZCRJvFeFq9+U/+w/n7y7MjVR5b2
	 6M3xBy1Fwk0528hqCgg91ol1Nzl2V1uPjZV+FqLjG6Fn+GPIbjjihkxD3AtjbmS+8Z5tz
	 f1Hqby0ey+hZR/8+hXWYOftDa/0JuKPzJ0EdNx4nPgWtf4SyzJovrBYIIScYle10ZvPFV
	 ifuAVx34DDsGZAoXDxaACDnkSRhqi7DupeQ6ouzGY5Y5Xij+3siiMwv33797AmFeD7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MRLiJWJF;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A60606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A60606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MRLiJWJF
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=NfpYTITWFGGi6GZ6peOpgzEZiv7WnwUWlFe8rIxweTc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797602632; v=1; x=1798207432;
 b=MRLiJWJFMIZzvynKFqFDcrDCCc7RyF+LCLAKMPCr6lD8KssfjUEY/3gajgSzK8Y7uZOLOlK4
 RGuKvJPHQmuArk8YRVVxuoekWqooIU8D1Gb7ivZ6hGOFCEqJ4uICp89rJvZKfFNAYU4v7f57RRV
 NIkm3r+0Au1jBBufBMqkAlKw=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f5f5d3327e165440;
	Fri, 18 Dec 2026 14:03:52 +0000
X-Mizu-Trace-ID: f5f5d3327e165440
X-Migadu-Flow: FLOW_OUT
Message-ID: <49890bc0-4bb4-4635-a119-216dfa9d5414@linux.dev>
Date: Fri, 18 Dec 2026 14:03:51 +0000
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
Subject: Re: [PATCH net-next] ice: make devlink param to configure misc ITR
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
 <sashiko-outbox-276423@kernel.org>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <sashiko-outbox-276423@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 23:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 11 potential
> issues to consider:
> - [Medium] ice: leak misc_interrupt_rate param in
>    ice_devlink_unregister_params()
> - [Medium] ice: unconditionally unregister sched params in
>    ice_devlink_register_params()
> - [Medium] ice: misc_interrupt_rate is not persisted across resets or
>    resume
> - [Medium] ice: unguarded GLINT_ITR MMIO in misc_interrupt_rate get/set
>    callbacks
> - [Medium] ice: race between misc_interrupt_rate callbacks and reset/PCI
>    recovery
> - [Low] ice: 32-bit GLINT_ITR read truncated to u8 in
>    ice_devlink_misc_irq_rate_get()
> - [Low] ice: missing ice_flush() after wr32() in
>    ice_devlink_misc_irq_rate_set()
> - [Low] ice: misc_interrupt_rate documented under Generic parameters in
>    ice.rst
> - [Low] ice: commit message states 124 us misc ITR default instead of
>    actual 50 us
> - [Low] ice: shift constant misused as bitmask in
>    ice_devlink_misc_irq_rate_validate()
> - [Low] ice: misc_interrupt_rate assumes 2 us granularity before
>    GLINT_CTL init
> --
> 
> commit b1cc823217b9761294456903480b0179512bdd30
> Author: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> 
> ice: make devlink param to configure misc ITR
> 
> This commit adds a runtime devlink parameter, misc_interrupt_rate, to
> read and configure the OICR miscellaneous interrupt moderation interval
> between 24 and 124 us, along with its documentation and ICE_ITR_40K
> definition.
> 
>> At 124us the hardware holds ready timestamps long enough to cap
>> the Tx timestamp rate on high pps rates. Make the rate configurable
>> through devlink param with the range of 24 to 124 us keeping 124 us
>> as default.
> 
> [Severity: Low]
> Is 124 us still the default misc ITR?  Commit 0b1419908406 ("ice:
> increase OICR interrupt moderation rate to 20K interrupts/sec") already
> changed ice_req_irq_msix_misc() to program ICE_ITR_20K (50 us), and this
> patch leaves that untouched, so the actual default is 50 us.

Agree, old value was used because of testing on 7.3.x builds, will 
update it in v2

> 
>> diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
>> index 792e9f8c846ab..4b1af6647add2 100644
>> --- a/Documentation/networking/devlink/ice.rst
>> +++ b/Documentation/networking/devlink/ice.rst
>> @@ -79,6 +79,9 @@ Parameters
>>        - Set the min MSI-X that will be used by the PF. This value inform how many
>>          MSI-X will be allocated statically. The range is from 2 to value set
>>          in msix_vec_per_pf_max.
>> +   * - ``misc_interrupt_rate``
>> +     - runtime
>> +     - Set the misc interrupt rate.  The range is from 24 to 124 us
>>   
>>   .. list-table:: Driver specific parameters implemented
>>       :widths: 5 5 90
> 
> [Severity: Low]
> Should misc_interrupt_rate be listed under the "Driver specific
> parameters implemented" table below instead of the generic parameters
> table?  It is registered with DEVLINK_PARAM_DRIVER(), not
> DEVLINK_PARAM_GENERIC().

Sure, will in the proper section in v2

> 
>> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> index 5a69f0f8a7bc4..141cb317c15e5 100644
>> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> @@ -1639,10 +1639,57 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
>>   	return 0;
>>   }
>>   
>> +static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
>> +					 struct devlink_param_gset_ctx *ctx,
>> +					 struct netlink_ext_ack *extack)
>> +{
>> +	struct ice_pf *pf = devlink_priv(devlink);
>> +	struct ice_hw *hw = &pf->hw;
>> +
>> +	ctx->val.vu8 = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
>> +	ctx->val.vu8 <<= ICE_ITR_GRAN_S;
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can ice_devlink_misc_irq_rate_get() and ice_devlink_misc_irq_rate_set()
> issue BAR0 MMIO reads or writes to GLINT_ITR when pf->oicr_irq is not
> allocated or the device is not operational?
> 
> For instance, ice_probe_recovery_mode() calls ice_init_devlink() without
> allocating MSI-X vectors (leaving pf->oicr_irq.index at 0), and
> ice_suspend() frees oicr_irq and enters PCI D3hot while devlink remains
> registered.  Because DEVLINK_CMD_PARAM_GET is unprivileged, any local
> user can trigger an invalid MMIO read, returning garbage such as 254 us
> or causing PCIe AER errors in D3hot.

Fair. Will add status check in v2.

> 
> [Severity: Low]
> Can assigning rd32() directly to u8 ctx->val.vu8 and shifting left by
> ICE_ITR_GRAN_S silently truncate the 12-bit GLINT_ITR value?  If the
> register holds a value >= 128 or rd32() returns 0xFFFFFFFF on a PCIe
> read error, this wraps and reports a bogus value (254 us for 0xFFFFFFFF)
> with a 0 return instead of an error.

Will correct it in v2

> 
>> +
>> +static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
>> +					 struct devlink_param_gset_ctx *ctx,
>> +					 struct netlink_ext_ack *extack)
>> +{
>> +	struct ice_pf *pf = devlink_priv(devlink);
>> +	struct ice_hw *hw = &pf->hw;
>> +
>> +	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
>> +	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Is the configured misc_interrupt_rate lost across resets, suspend/resume,
> and devlink driver_reinit?  Because ice_devlink_misc_irq_rate_set() only
> writes the volatile GLINT_ITR register without saving the value in struct
> ice_pf, ice_req_irq_msix_misc() unconditionally overwrites GLINT_ITR back
> to ICE_ITR_20K (50 us) during ice_rebuild() and resume.

Not sure we have to keep the value. Reinit has to reset configurations
to defaults.

> 
> [Severity: Medium]
> Can ice_devlink_misc_irq_rate_set() and ice_devlink_misc_irq_rate_get()
> race with asynchronous resets or PCI error recovery?
> 
> Devlink holds only devl_lock around these callbacks, while
> ice_reset_subtask() and PCI error handlers never acquire devl_lock and
> these callbacks do not call ice_wait_for_reset() or check reset state:
> 
> CPU0                              CPU1
> ice_devlink_misc_irq_rate_set()   ice_reset_subtask()
>    wr32(hw, GLINT_ITR(...), val)     ice_rebuild()
>    return 0                            ice_req_irq_msix_misc()
>                                          wr32(hw, GLINT_ITR(...), ...)
>                                            <-- overwrites val with ICE_ITR_20K
> 
> A concurrent get() during reset or PCI channel offline can likewise read
> transient 0 or 0xFFFFFFFF from BAR0.

ice_reset_subtask() doesn't aquire any locks. The simplest way to avoid
biggest issues is to add state check which is already planned for v2.

> 
> [Severity: Low]
> Does ice_devlink_misc_irq_rate_set() need an ice_flush(hw) after wr32()?
> When no netlink listener is subscribed, devlink_param_notify() returns
> without calling the getter, leaving the posted PCIe write to GLINT_ITR
> unflushed until a later MMIO read, unlike ice_set_rc_coalesce() and
> ice_req_irq_msix_misc().

yep, will add ice_flush()

> 
> [Severity: Low]
> Can ice_devlink_misc_irq_rate_set() and ice_devlink_misc_irq_rate_get()
> assume 2 us ITR granularity before GLINT_CTL has been initialized?
> 
> On 25G-class hardware (ICE_MAX_AGG_BW_25G), GLINT_CTL defaults to 4 us
> granularity at power-on/reset until ice_cfg_itr_gran() runs from
> ice_vsi_cfg_msix().  In safe mode or after a non-fatal ice_init_fdir()
> failure, devlink params are exposed before any VSI is opened, so shifting
> by ICE_ITR_GRAN_S programs double the requested interval (48-248 us)
> while get() reports half the actual interval.

Safe mode will block updates to this parameter in v2

> 
>> +
>> +static int
>> +ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
>> +				   union devlink_param_value *val,
>> +				   struct netlink_ext_ack *extack)
>> +{
>> +	if (val->vu8 & ICE_ITR_GRAN_S) {
>> +		NL_SET_ERR_MSG_FMT_MOD(extack,
>> +				       "ITR granularity is always %ld us",
>> +				       ICE_ITR_GRAN_US);
>> +		return -EINVAL;
>> +	}
> 
> [Severity: Low]
> Should this check use !IS_ALIGNED(val->vu8, ICE_ITR_GRAN_US) instead of
> masking with the shift count ICE_ITR_GRAN_S?  Masking with ICE_ITR_GRAN_S
> only works by coincidence while ICE_ITR_GRAN_S is 1 (BIT(1) - 1 == 1).
> Also, ICE_ITR_GRAN_US is unsigned long, so %lu matches its type better
> than %ld.
> 

Will change it in v2

> [ ... ]
> 
>> @@ -1797,6 +1854,11 @@ int ice_devlink_register_params(struct ice_pf *pf)
>>   	if (status)
>>   		goto unregister_msix_params;
>>   
>> +	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
>> +				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
>> +	if (status)
>> +		goto unregister_sched_params;
>> +
> 
> [Severity: Medium]
> Does this leak the devlink_param_item for misc_interrupt_rate on PF
> teardown?  ice_devlink_unregister_params() does not call
> devl_params_unregister() for ice_dvl_misc_irq_rate_params, and
> xa_destroy(&devlink->params) in devlink_free() does not free remaining
> entries, leaking the allocation on every ice_remove() or probe rollback.

Agree, rollback is forgotten, will be in v2

> 
> [ ... ]
> 
>> @@ -1813,6 +1875,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
>>   
>>   	return 0;
>>   
>> +unregister_sched_params:
>> +	devl_params_unregister(devlink, ice_dvl_sched_params,
>> +			       ARRAY_SIZE(ice_dvl_sched_params));
>>   unregister_msix_params:
>>   	devl_params_unregister(devlink, ice_dvl_msix_params,
>>   			       ARRAY_SIZE(ice_dvl_msix_params));
> 
> [Severity: Medium]
> Can this unwind path trigger WARN_ON(!param_item) in
> devlink_param_unregister()?  ice_dvl_sched_params is only registered when
> hw->func_caps.common_cap.tx_sched_topo_comp_mode_en is true, so if
> registering ice_dvl_misc_irq_rate_params fails when that flag is false
> (for example in ice_probe_recovery_mode()), unregister_sched_params
> unregisters parameters that were never registered.
> 

Got it. will re-order registration

