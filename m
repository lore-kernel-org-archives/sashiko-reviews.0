Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420351;
	b=tVIUTd59B1wvQrDuZclFyiL8cRTqSoQj0zvl5Coh1YpoeIXXW/9t9QNU1wwxCVR1zQfQ
	 RnIYWeZPvuRcN+NzQ44mxnfyyPNBBBI2BOyBBn9E+E66DvNOUAxUEJRWt2Vi4EpZl5coo
	 J8vsXRGoGIKLFh3DygXY1ysuk8rtbDySx6XI/YZ+x0auQ6cxae5/1qJFYsYFj+otkA98W
	 wksfhMGhfg1eDit0f2pjGPooGkAJfa1Ze11zajTWXaX8Ef8ErX7DPpG4Xz06llPxuMrRv
	 e/F2pYN5Cs4axajD4v0GzrVIRMjaQ1KqoQU0EHumLmVjwOxrYnr4z6gCwxpzMMOa5hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dBPGev4B9gpqhUvZNmPv0NPCvbA3OEPqjRnQF3Uu7kc=;
	b=VBdOsQARHwpJOl8xOAHxtdjOCBSVrjOV8YeMKAr9mHRWWgXtpP3VMltAaofMduySBK3n
	 akW6KB2QwfhyYZ70IsM4XUooDcE67KmJQWtGx1E4860SXB2JTJcMr2XBPa09KBiHkSPW8
	 1ug/+UK3xeBH4RSfF/cxOUGsDexJk0gsMet+DDOtHOOkdBJokp4F2Ya3xoOaKg0G7Sc3Q
	 GoSV65heg3Vvbv6FtYneN2q+Z2QDYn3OwNjqWfPkRVsKp3b27tnvzORoo/r8eImA293l7
	 wobbDeYtkhzc7+UGKqFvgo6cuXfsCfv1o1Ft3Sq8vK2dWwMkQt+lSo4lP4P8xrhfCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK7k6Wbm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185FA606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK7k6Wbm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so673419f8f.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 03:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420349; x=1798025149; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBPGev4B9gpqhUvZNmPv0NPCvbA3OEPqjRnQF3Uu7kc=;
        b=zK7k6WbmZE3T1UrmLEoa7uxRA+C7hZf+J2HDIAlXD/B7/+hF9mZPlqb+GpQar3wlI5
         XwpzXnO3lQ8He4OaGMhsK5cW0NCCbM8xjjcBblR9OHFOH8r32gpfPE80BuTJ/i9GACVm
         ya6NZceYoqs7uVQU1NZZpCZ0XLndDf2vRh4HTrk9NLBWbfAiiftDoIlEwdSdt2RGHP2p
         i7LvLQJGiYj8PnNcpykcYV3aFnTNGhtEywn+a5/N1c+4le8AMeQRJ3d+r+AQMPKlZ2fk
         GIEdkJ561XrCm2lhcDBIMhBBuxAtGR4HQRftoSLkRgzi1Eru+pLP8unYN7fnG/yq+sVd
         cWmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420349; x=1798025149;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBPGev4B9gpqhUvZNmPv0NPCvbA3OEPqjRnQF3Uu7kc=;
        b=fv6qQvAcNa5pUXihhshGPFkXNtWaScOl+oYnz23sMOr2nz5rro4GGqXtUy3mBLRHl7
         8TlZA9QDd8oECWeyO+K1E3rGiRXlQJ9zixXc1+sToUNCQms65GfECCFHchem0Y2QMm9C
         7R7yi8yv06ieAWyFMmclZlquVTLVLvI9DFCM0IpObS6r32KZM/vITrAMKXbhqSCn2VuZ
         81V7wl/ZDyZ13RVoPMRQ7yvS62L5nFmdUeLIQYIVcJ4fUx80bn2gDDc3HDIBtT3GYlwL
         wXJ+Qk1upwARPNV7gRKbQJqAauRhd+J+k/Du5dhxNoYCTNhv10cIs7TAm22UVYdQcUrg
         K+BQ==
X-Gm-Message-State: AB4q+uGIu5vD97t0OsWMyVnMjNPkynjrNGHvImsMldLLYKVi+Ijj49gN
	zlNAx60SPIun8hFQpbgL+f84hDEWmVSnckpYCVHBSqCAXm4zlV+mcmMSTMLh3w==
X-Gm-Gg: AZFdTZdmsbtMnGYQJnT3n3JelS3PD2BjeXEAL9P8PvpMaVNAswggC5BglXRnXpFpI3K
	n5OroS0Ag802RfArxc+hlO0FrVlyvm/2DYHvM5z1JIdt23+cMEoO5/HQH62lpeFSK9lfRBZxsZ4
	iRUXTjbMWQ58t+IvEbvxkCThRlAO7qnqJ98vIbsnHW2vIUcDPH5Q+4VJfU2KfrqItVy3OB2JDha
	l82Rvt4lsYyPRnV0X2FGOpSqZBcE9GQbFQUz5e+K7tL33erYKPCFFL7XLQEeVi+MhK+qgdVqkXz
	w75cle9+g90iuoYebvxfef0fau0DFThnXimaTirI/ZPizI49yyyFzhbmpWqyOihot9Zsigh+Cep
	BawDc1ASEkEjrd8ieMwQkd/6o9aGcu7ViNLQS+q2aiN2u4nYNQ3MSrLrwcWWtWTZuEziMPyqtj4
	D2kCRbFOFkhRpWmBmqCApv41w2vgZcvZKwKxcRYMBm9G2uK1GPpICb7k7GPjVEjYuiRORIfnz1u
	fTNTrcAc43qeh2XyfQNmoKyuFVKBSNTQU7u9B9K61MiYaIfRTg3cZ98lzOsN2q5VzxUly06NIi1
	SVk6ea1GC4KcDcmmH98Ai+LeVMapH45swUqGlJpUh0lfgYRAOuvX8erZ6raQ+cMJG/CkvGfcFQw
	07xPKoQ==
X-Received: by 2002:a05:600c:37c4:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bd936bf338mr35165575e9.10.1797420349175;
        Wed, 16 Dec 2026 03:25:49 -0800 (PST)
Received: from [192.168.2.123] (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm50442985e9.2.2026.12.16.03.25.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:25:48 -0800 (PST)
Message-ID: <5c8ef2d5-33dd-4200-a2ee-f2f210d13ae9@gmail.com>
Date: Wed, 16 Dec 2026 12:25:46 +0100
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
Subject: Re: [PATCH 1/3] drm/amd/display: Preserve link state across same-sink
 HDMI HPD debounce
To: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org
References: <20261214150703.1702299-1-zboszor@gmail.com>
 <sashiko-outbox-268876@kernel.org>
Content-Language: en-US
From: =?UTF-8?B?QsO2c3rDtnJtw6lueWkgWm9sdMOhbg==?= <zboszor@gmail.com>
In-Reply-To: <sashiko-outbox-268876@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

2026. 12. 14. 16:31 keltezéssel, sashiko-bot@kernel.org írta:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] drm/amd/display: GPU reset deadlock on dc_lock in
>    handle_hpd_irq_helper()
> - [High] drm/amd/display: restoring link_state_valid breaks HDMI FRL
>    verification
> - [Medium] drm/amd/display: stale hdmi_prev_link_state_valid TOCTOU
>    across debounce
> - [Medium] drm/amd/display: link_state_valid restore skips HDMI 2.0 SCDC
>    re-enable
> - [Low] drm/amd/display: missing Fixes trailer for HDMI HPD filter
>    commit
> --
>
> commit 194d03b4835dd67c4f4a45f080812173f98924f3
> Author: Zoltán Böszörményi <zboszor@gmail.com>
>
>> drm/amd/display: Preserve link state across same-sink HDMI HPD debounce
>>
>> dc_link_detect() clears link_state_valid when a sink reconnects, even if
>> the same sink comes back with an identical EDID. After the HDMI HPD
>> debounce worker recognised an unchanged sink it only suppressed the
>> hotplug event, so the next commit still saw an invalid link and fully
>> restarted the stream, interrupting TMDS on sinks that briefly pulse HPD.
>>
>> Cache link_state_valid when the disconnect is deferred and restore it
>> after re-detection if the sink is unchanged.
>>
>> Add a KUnit case for the restore helper.
>>
>> Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
>> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
>> Co-authored-by: Copilot
> [Severity: Low]
> This fixes a bug in the HDMI HPD debounce filter where same-sink reconnects
> still restarted the stream.  Should this include:
>
>    Fixes: c918e75e1ed9 ("drm/amd/display: Add an HPD filter for HDMI")
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
>> index 58470dd5a074b..30db276ec78b4 100644
>> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
>> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
>> @@ -1292,6 +1292,18 @@ STATIC_IFN_KUNIT bool are_sinks_equal(const struct dc_sink *sink1, const struct
>>   }
>>   EXPORT_IF_KUNIT(are_sinks_equal);
>>   
>> +STATIC_IFN_KUNIT bool amdgpu_dm_restore_link_state_if_sink_unchanged(
>> +	struct dc_link *link, const struct dc_sink *prev_sink,
>> +	bool prev_link_state_valid)
>> +{
>> +	if (!are_sinks_equal(link->local_sink, prev_sink))
>> +		return false;
>> +
>> +	link->link_state_valid = prev_link_state_valid;
>> +	return true;
>> +}
>> +EXPORT_IF_KUNIT(amdgpu_dm_restore_link_state_if_sink_unchanged);
> [Severity: High]
> Can restoring link_state_valid leave HDMI 2.1 FRL-capable displays dark
> after a same-sink HPD debounce?

Disregard this series.

>
> For an HDMI FRL-capable connector and sink, dc_link_detect() runs
> verify_link_capability_destructive(), which blanks active streams via
> link_set_all_streams_dpms_off_for_link() and calls hdmi_frl_verify_link_cap()
> to disable link output and power down the PHY clock source.  In addition,
> when the EDID matches, detect_link_and_local_sink() remaps link->local_sink
> to the same dc_sink pointer cached in hdmi_prev_sink; if FRL verification
> downgrades local_sink->sink_signal in place to SIGNAL_TYPE_HDMI_TYPE_A,
> prev_sink->sink_signal changes too, so are_sinks_equal() still returns true.
>
> Forcing link_state_valid back to true without checking whether the link is
> still active or its signal type changed causes subsequent dc_commit_streams()
> calls to treat the stream as unchanged in streams_changed() and
> apply_ctx_to_hw(), skipping re-enablement of the torn-down hardware link.
>
> [Severity: Medium]
> Does restoring link_state_valid to true skip HDMI 2.0 SCDC re-enablement
> when a sink resets its scrambler state across the HPD drop?
>
> For HDMI 2.0 modes above 340 MHz (or LTE_340MCSC_SCRAMBLE), write_scdc_data()
> only runs from link enable paths such as enable_link_hdmi().  During
> dc_link_detect(), read_scdc_caps() reads only the SCDC OUI and Device ID and
> never checks TMDS_CONFIG or scrambler status.
>
> If the sink clears SCDC TMDS_Config during a debounced HPD pulse or brief
> replug, restoring link_state_valid to true skips enable_link_hdmi(), leaving
> the GPU transmitting scrambled 1/40 TMDS while the sink expects unscrambled
> 1/10 TMDS and stays dark.
>
> [ ... ]
>
>> @@ -1330,19 +1342,17 @@ void amdgpu_dm_hdmi_hpd_debounce_work(struct work_struct *work)
>>   			reallow_idle = true;
>>   		}
>>   		ret = dc_link_detect(aconnector->dc_link, DETECT_REASON_HPD);
>> +		if (ret)
>> +			fake_reconnect = amdgpu_dm_restore_link_state_if_sink_unchanged(
>> +				aconnector->dc_link, aconnector->hdmi_prev_sink,
>> +				aconnector->hdmi_prev_link_state_valid);
>>   	}
> [Severity: Medium]
> Can hdmi_prev_link_state_valid go stale during the debounce delay and
> clobber link->link_state_valid?
>
> CPU0 (HPD / debounce)             CPU1 (FRL poll)
> handle_hpd_irq_helper()
>    lock(&dm->dc_lock)
>    hdmi_prev_link_state_valid = true
>    unlock(&dm->dc_lock)
>    mod_delayed_work(...)
>                                    hdmi_frl_status_polling_work()
>                                      lock(&dm->dc_lock)
>                                      dc_link_detect(..., RETRAIN)
>                                        link_state_valid = false
>                                      unlock(&dm->dc_lock)
> amdgpu_dm_hdmi_hpd_debounce_work()
>    lock(&dm->dc_lock)
>    dc_link_detect(..., HPD)
>    link_state_valid = true  <-- overwrites false
>    unlock(&dm->dc_lock)
>
> handle_hpd_irq_helper() snapshots link_state_valid and drops both dc_lock
> and hpd_lock up to 5000 ms before the debounce worker runs.  During that
> window, hdmi_frl_status_polling_work() (or an atomic commit enabling the
> stream) can update link_state_valid under dc_lock alone, and the worker
> later overwrites it with the stale snapshot.
>
> Sampling aconnector->dc_link->link_state_valid locally inside
> amdgpu_dm_hdmi_hpd_debounce_work() under its existing dc_lock guard right
> before dc_link_detect() makes the read-detect-restore atomic and removes
> the need for hdmi_prev_link_state_valid.
>
> [ ... ]
>
>> @@ -1435,6 +1446,10 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
>>   		aconnector->hdmi_prev_sink = aconnector->dc_link->local_sink;
>>   		if (aconnector->hdmi_prev_sink)
>>   			dc_sink_retain(aconnector->hdmi_prev_sink);
>> +		scoped_guard(mutex, &adev->dm.dc_lock) {
>> +			aconnector->hdmi_prev_link_state_valid =
>> +				aconnector->dc_link->link_state_valid;
>> +		}
>>   
>>   		/* Schedule delayed detection. */
>>   		if (mod_delayed_work(system_percpu_wq,
> [Severity: High]
> Can acquiring adev->dm.dc_lock here without checking amdgpu_in_reset(adev)
> deadlock GPU reset?
>
> CPU0 (GPU reset)                  CPU1 (HPD work)
> dm_suspend()
>    lock(&dm->dc_lock)
>    amdgpu_dm_irq_suspend()
>      flush_work(&handler->work)
>                                    handle_hpd_irq_helper()
>                                      lock(&dm->dc_lock)  <-- blocks
>
>   *** DEADLOCK ***
>
> During GPU reset, dm_suspend() holds dm->dc_lock across
> amdgpu_dm_irq_suspend(), which flushes all HPD work items.  Unlike the
> sibling else branch in handle_hpd_irq_helper() that guards dc_lock with
> !amdgpu_in_reset(adev), this scoped_guard() acquires dc_lock unconditionally,
> hanging GPU reset recovery until reboot.
>
> Sampling link_state_valid inside amdgpu_dm_hdmi_hpd_debounce_work() under
> its existing dc_lock scope removes the dc_lock acquisition here altogether.
>

