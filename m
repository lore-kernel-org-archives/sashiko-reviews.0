Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773500;
	b=24LFAMWxQjqV/HBw7EFr8nAMfgoIsuTOp7xQ2QbEX7MDeXHmdtReZ/HvMgZ1V9ZAPVpJ
	 ZanuJzDA7rHUrnMlmuCRLD93I8j123lFRxR2jL9/U5QSxEQhGyd9zBtpplnVlHib+tgF1
	 By148ohQz2bv2SWiAydXqz+v1vFTe9wyZVRkClXv2D+fXyrYm4q1qW5/OjktMuMXuPQdC
	 mVIJkToZNAthGryAgZ3OyfD+eOHZmNrdUwexwuPDq8tZQYDoZt5mV9eI4LbOYVIomrJmU
	 HvZjgeXNsf2HBr6oQI/12ym/hKithkJR4n/8FxbVp7jzaB5ahkjIr97pyIa2ISqLnYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773500;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=obrAkSwHhcPTNMqW8ezu3N8rT0mFVhzOQsNd6c//4hI=;
	b=uAcVkiHZLZi4B5Z3QSXXwcVpj8fclGQwTUgEXgYUmhLmeiW7JEMZHDnKiT2SU6ZqAmu3
	 gcCdAx1f8Pdy1E12nq5jycLn0WHc9RqBm4ni3DRtUl59D68p6CyyP8r7kdxLxHQZOMUJg
	 8ZiWN4ogI2f40w5gcCnmHqtvzjh/06bi61F3saxiG02eNvU522N6uXpoyD1/MixKW7WZb
	 +pY//8dUVhlzw2NUbLuyBzZgrGFUz7NYTIcrgSfk+cxAN76N+UI09+v2aJKYmWH1rniXj
	 FAi+gidLSEZzMMXvQnQjVqRWck5UBgxmucWiE0iXyww1DCm/VRpyQvQ4XzLGl+0cIHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CAFaQKgB;
	arc=none smtp.remote-ip=91.218.175.9
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176B5606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 13:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CAFaQKgB
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=LsXnrW4RFxfBXaoUn0MtinJ6HUirnhYtNMHGRJuIa+I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797773495; v=1; x=1798378295;
 b=CAFaQKgBNvZlB7qP/10WjlanU9UFk32utXICUY1CgnVaTj77EcMQWwDYBWmUrPeb07i56Z9D
 tgwt8updm+WnAhnZQZYJggvyTquu5MpH6wbcsEdR9W5VuPgAncYv9LrdI0NoYAcGiXwYAAdZ3+F
 ia+mxF2n/SKKg6gghGG9igpE=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 37d5a4731b87e6fd;
	Sun, 20 Dec 2026 13:31:35 +0000
X-Mizu-Trace-ID: 37d5a4731b87e6fd
X-Migadu-Flow: FLOW_OUT
Message-ID: <8a5a036e-4f9f-43c1-9929-ea60bb1de581@linux.dev>
Date: Sun, 20 Dec 2026 13:31:31 +0000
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
Subject: Re: [PATCH net-next v2] ice: make devlink param to configure misc ITR
To: sashiko-reviews@lists.linux.dev,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
References: <20261218144846.3040308-1-vadim.fedorenko@linux.dev>
 <sashiko-outbox-279542@kernel.org>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <sashiko-outbox-279542@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 14:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] ice: misc_interrupt_rate not persisted across resets or
>    resume
> - [Medium] ice: -EPERM in ice_devlink_misc_irq_rate_get() aborts param
>    dumps
> - [Medium] ice: stale oicr_irq MMIO in misc_interrupt_rate after reinit
>    down
> - [Medium] ice: unsynchronized misc_interrupt_rate MMIO and reinit state
>    gap
> - [Low] ice: misaligned RST list-table indentation in ice.rst
> - [Low] ice: misc_interrupt_rate assumes 2 us granularity before
>    GLINT_CTL init
> --
> 
> commit 8c9083a7905b2b82525686f9a622e94d07919ec7
> Author: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> 
> ice: make devlink param to configure misc ITR
> 
> This commit adds a runtime devlink parameter, misc_interrupt_rate, to
> configure the interrupt moderation interval of the misc IRQ between 24
> and 124 us.
> 
>> diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
>> index 792e9f8c846ab..e2294a6740fe5 100644
>> --- a/Documentation/networking/devlink/ice.rst
>> +++ b/Documentation/networking/devlink/ice.rst
>> @@ -104,6 +104,9 @@ Parameters
>>           one port capacity at cost of the another. User needs to disable
>>           local forwarding on one of the ports in order have increased capacity
>>           on the ``prioritized`` port.
>> +   * - ``misc_interrupt_rate``
>> +     - runtime
>> +     - Set the misc interrupt rate.  The range is from 24 to 124 us
> 
> [Severity: Low]
> The new list-table row is indented by 3 and 5 spaces, whereas the
> enclosing "Driver specific parameters implemented" table uses 4 and 6
> spaces (matching local_forwarding above).  This causes an unexpected
> unindent warning and a list-table parse error during make htmldocs.

Fixed in v3

> 
>> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> index 5a69f0f8a7bc4..c556c474fbb14 100644
>> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> @@ -1639,10 +1639,84 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
>>   	return 0;
>>   }
>>   
>> +static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
>> +					 struct devlink_param_gset_ctx *ctx,
>> +					 struct netlink_ext_ack *extack)
>> +{
>> +	struct ice_pf *pf = devlink_priv(devlink);
>> +	struct ice_hw *hw = &pf->hw;
>> +	u32 val;
>> +
>> +	if (!ice_pf_state_is_nominal(pf)) {
>> +		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
>> +		return -EPERM;
>> +	}
> 
> [Severity: Medium]
> Should this return -EOPNOTSUPP instead of -EPERM when the PF state is
> not nominal?
 > > devlink_nl_param_get_dump_one() only skips parameters that return
> -EOPNOTSUPP; any other error breaks out of the dump and propagates to
> userspace.  Because ice_devlink_register_params() registers
> misc_interrupt_rate even in firmware recovery mode (where ICE_DOWN
> stays permanently set), returning -EPERM aborts "devlink dev param
> show" for the remaining parameters on this PF and any subsequent
> devlink devices.

Fixed in v3

> 
>> +	
>> +	val = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
> 
> [Severity: Medium]
> Can this read (and the matching write in ice_devlink_misc_irq_rate_set())
> access GLINT_ITR using a freed pf->oicr_irq.index after
> ice_devlink_reinit_down()?
> 
> ice_devlink_reinit_down() calls ice_free_irq_msix_misc() (which frees
> pf->oicr_irq without invalidating pf->oicr_irq.index), issues a PFR
> reset, and clears the interrupt scheme, but never sets ICE_DOWN or any
> other bit before ICE_STATE_NOMINAL_CHECK_BITS in pf->state.  During a
> driver_reinit reload with a netns change, devlink_reload_netns_change()
> calls ice_devlink_misc_irq_rate_get() while torn down and reports the
> post-reset register value (0), and if ice_devlink_reinit_up() fails,
> both get and set keep performing MMIO against the freed vector index.

added set ICE_DOWN bit in ice_unload() to mirror ice_load() clearing it.

> 
>> +	if (val == U32_MAX) {
>> +		NL_SET_ERR_MSG_MOD(extack, "The bus is not ready");
>> +		return -ENXIO;
>> +	}
>> +	val <<= ICE_ITR_GRAN_S;
> 
> [Severity: Low]
> Does shifting by ICE_ITR_GRAN_S here (and in
> ice_devlink_misc_irq_rate_set()) assume 2 us granularity before
> GLINT_CTL has been programmed?
> 
> On 25G-class hardware (ICE_MAX_AGG_BW_25G), GLINT_CTL defaults to 4 us
> granularity at power-on and after core/global/EMP resets until
> ice_cfg_itr_gran() overrides it via ice_vsi_cfg_msix().  If
> ice_init_fdir() fails during probe or the device resets while the
> netdev is down, set() programs double the requested interval and get()
> reports half the actual hardware interval; in safe mode, validate()
> blocks set() but get() still misreports the value.

I believe this one can be ignored

> 
> [ ... ]
> 
>> +static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
>> +					 struct devlink_param_gset_ctx *ctx,
>> +					 struct netlink_ext_ack *extack)
>> +{
>> +	struct ice_pf *pf = devlink_priv(devlink);
>> +	struct ice_hw *hw = &pf->hw;
>> +
>> +	if (!ice_pf_state_is_nominal(pf)) {
>> +		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
>> +		return -EPERM;
>> +	}
> 
> [Severity: Medium]
> Is ice_pf_state_is_nominal(pf) synchronized against concurrent state
> transitions in ice_devlink_misc_irq_rate_get() and
> ice_devlink_misc_irq_rate_set()?
> 
> Devlink param callbacks hold only devl_lock, while ethtool self-tests
> hold rtnl_lock and reset/suspend paths run without devl_lock:
> 
> CPU0                                  CPU1
> ice_devlink_misc_irq_rate_set()
>    devl_lock()
>    ice_pf_state_is_nominal(pf) == true
>                                        ice_self_test()
>                                          rtnl_lock()
>                                          set_bit(ICE_TESTING, pf->state)
>                                          ice_reg_pattern_test()
>                                            orig_val = rd32(GLINT_ITR)
>                                            wr32(GLINT_ITR, pattern)
>    wr32(GLINT_ITR, new_val)
>                                            rd32(GLINT_ITR) != pattern
>                                              <-- test fails, orig_val lost
> 
> The same TOCTOU window races with ice_reset_subtask() and ice_suspend(),
> allowing BAR0 MMIO during an active reset or D3hot transition and
> letting concurrent rebuilds overwrite the new rate or cause spurious
> -E2BIG / 0 us reads.

Przemek, what would be the correct locking in these cases? AFAIU,
other devlink params are also racy the same way with current locking
schema.

> 
>> +
>> +	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
>> +	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
>> +	ice_flush(hw);
> 
> [Severity: Medium]
> Should the configured misc_interrupt_rate be saved in struct ice_pf so
> it survives resets and suspend/resume?
> 
> ice_req_irq_msix_misc() unconditionally reprograms
> GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index) to ICE_ITR_20K (50 us) during
> ice_rebuild() and ice_reinit_interrupt_scheme(), silently discarding
> the runtime setting without notifying userspace and reintroducing the
> Tx timestamp rate cap.

Przemek, would you prefer to keep default value after reset, or should I
implement recovery as Sashiko suggests? I have no strong opinion

