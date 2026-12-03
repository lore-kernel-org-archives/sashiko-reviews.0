Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259370;
	b=X0lDrOOZyCUO7ZFKjz7i8m6r4maTB+fLg9wl1gb17CdYzyq7Tdqy8130pRMCwqdCrUnX
	 /g3LaotbaHxq/s1b9JoEn7PVzI03A1mlyIVFD5TpXrdly32W7OpbRr5F86Y/u8hAl8vXM
	 DnMDaXPqxw0Y4o0BDnIphNobT3R4a+v8ScroeJWAIviNa+z7JZ94hHKg7g3tnE0Nfr3XR
	 ZVJua0XwA65+i8l+zrnBtQF0rE3nTbC840BJaabj/YrzcEj2a0Jzkfj55em4iL9p+ELvJ
	 gvAwq+XGMI0wW9spTz7VeGwfq9cGkE3GoDVYgStBefkq6+E5P1e387vRzPbub+wvZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0sCMymM5BpQ0zeVBy7uGEqgM9hphGlMUaBYosfDsoR8=;
	b=nj/dWDJ2oUeEyZlJPWjgP5GS7LtjIfLfdyP+0FK/a8/3sPU8Pv5PMeQ3VOYND6HIckzH
	 YyMQUCpYDIeoRLc39gdsSBXRIaPvXMFHUa8sAJRs5mMN2e2FsMhqLTG2ls1zG2TIQNEr4
	 HdIZ53erxnPwf+caNX3vTOTOEZigJyDkhEAkpRVjOk24ercqmIvs7u4QNUL80xDm+idti
	 rXlb+B0S4tE6bMlpzw8M/w4yOr9yOliLgxdMuDQkOuzLo6yMt8zDlLb1FUAS7w8zjRvEv
	 4lyZrwJRdKUVBzHXOvY4Xscn7owwPiOImtF2BkqyBRoZXkWx8JWN/nCUOPxbPCpETtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FPy3fs9N;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6A4606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 00:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FPy3fs9N
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adfb0c9e3cso12305341fa.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 16:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796259368; x=1796864168; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0sCMymM5BpQ0zeVBy7uGEqgM9hphGlMUaBYosfDsoR8=;
        b=FPy3fs9Nh+nBemvfN2VCZLR63S8CC7lv2oHfYBVbGGiEET/bql2yxvtyhr0xQ4wroS
         SFgz7TIc3hVGbftI47Ebp6S/BBFD/mcgkAxEXaxH+UPGV0bAhz17TaYoh2l0TcGql5l+
         WpfGOc2OkEGl8CSZtO/ZlouAPyPRiS3GHp6YXiG/SDIugwBYmQMJoAV7IVsBVhPjOWQm
         1jNaNUwTcnJ2m8Li7FkO5ttBxenbSeIu1QG93lo0sQCgtuMoB33JyrZ09xazoyqlr25f
         Xk/MWecztaAZKbvGjwA37HVDe499dGEyfvfw5b+WVELjq9nAMn4OGh6zPDmGdedpswjV
         tMcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259368; x=1796864168;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sCMymM5BpQ0zeVBy7uGEqgM9hphGlMUaBYosfDsoR8=;
        b=aQjf8VNI7mYmkORu8VeH97u6QHV5mRatxMBxUyi88w6geRAwWIEo9nCcgtnIlm/vsV
         DmRzaF4Quo8QyBGoxwSydGXbxvlvaTTj8isx6Tj0sQWNql/HvjJRb/aqxoQWLztJ91F+
         Hs4pF92sp5a+3SAml1FtmbJ1o+09LgsWR6nIhBItySfeUz+hlaDoUsliPkY4l1+CrmlF
         vJCLh4Fj8P7pJocNL4O6VQVEwqqoU0n45zkmHN2cxmjb9yy7yHmE7tTlqXKCR4tWFc5w
         xo6h/NYzptscBg2CAWkeYwYqrKHNeMeoflrTFy0OxqK8NfQGEx7zU6IGgaGytKsooVdQ
         bkbg==
X-Gm-Message-State: APuU4Z+C91XPhi0XfGyz+ysg8Q4Fr+4s/ZSTil0ZTHD8kKMI9lmbiG7R
	9Wc3INf/p5wG4PAMTaG6utkEtLYP+KmijDXd1gXp66Fs8TM2E5CselF9/jgmuAIoAorpBtgz84e
	DVZWWCcw=
X-Gm-Gg: AZFdTZe7KhQp38KRdJAVnaNYfdpZPDd4+IUwJS0wrE3VClh1Z97gTZVm5Q2g87Y1WH3
	1eHyI0xUTW4fxmag3O29PRiB9LCXbXFrVZc37OCsXxx0K2ZYMtMQWloqNUj50VitDUiRCWXw4nz
	J1pzlcoR5wwIM9fdtrQzAq4PjOxFL14oH24OeYT6+iH9R9QjsKmJEDx/PB8tKKdhyh8BHGsA2zA
	R9dqkJ0MOeZwV1h7hNZ8XNXgNN+Apvm1nkltJ5gnhFtAfyt7s4zRSY1/t1zogVi9TPwz01N2Qp/
	SbtwSVHWngysgrSjaNtqtIlT7gPjO5kNWzsEKc6vyCscHuh4XY0cmmmYm5ZZYZvf9OkAxH+YrEQ
	vImV9kWwW/zHcjgcYxuumrljCfIRuJBuDxHsW+cLgG5cMoVXmW/kLaVJwTRjKX6KZkrX5q/UI7o
	KxEcriaZz5kPDgBLXQlo1y1YNxB/lhU5uD2aWwHhEtWqGnpc88Y3P/O461Hllmi/3jOhoZNfzDm
	SlhBdAwGN+as5+mErCl468rNPBYpoeTG2/R5q36lf6SjlTGVf3sHSUgqu2qlooQXAJpt689qdHU
	A5kodI41yjyjlcgSoYOLDJ4nfFD1o/YSP0QY20pbfs40QqyQffHgaf7CSMPGEEjNpEhBJ5e5PPk
	I6WfOLg==
X-Received: by 2002:a05:6512:3408:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c37aeb6296mr49416e87.0.1796259367482;
        Wed, 02 Dec 2026 16:56:07 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd04fdafsm9962646e87.61.2026.12.02.16.56.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:56:07 -0800 (PST)
Message-ID: <e0b911cd-2dd7-4177-b05a-48ff84206398@linaro.org>
Date: Thu, 3 Dec 2026 02:56:06 +0200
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
Subject: Re: [PATCH 3/3] scsi: ufs: core: Enter hibern8 before
 ufshcd_suspend() gates the clocks
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
References: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
 <20261202235113.1632498-4-vladimir.zapolskiy@linaro.org>
 <sashiko-outbox-246816@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <sashiko-outbox-246816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 02:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] scsi: ufs: core: link state mismatch between vops suspend and
>    resume
> - [High] scsi: ufs: core: broken link state on hibern8 failure in
>    ufshcd_suspend()
> - [Medium] scsi: ufs: core: link state mismatch in
>    ufshcd_rpm_ok_for_spm()
> - [Medium] scsi: ufs: core: missing hibern8 rollback in ufshcd_suspend()
>    error path
> - [Low] scsi: ufs: core: Fixes tag cites 57d104c153d3 instead of
>    1ab27c9cf8b6
> --
> 
> commit 6a05a39d71fec3d3537f39c83c27329442fd5d45
> Author: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> 
>> scsi: ufs: core: Enter hibern8 before ufshcd_suspend() gates the clocks
>>
>> Hosts with UFSHCD_CAP_HIBERN8_WITH_CLK_GATING may gate their clocks only
>> with the link in hibern8, and if ufshcd_gate_work() complies to it,
>> ufshcd_suspend() does not, because with rpm_lvl 0 or 2 it turns the
>> clocks off under an active link. As a result no request then completes
>> after the next resume until the host is reset, and every access after
>> a runtime suspend stalls for 8 to 11 seconds.
>>
>> Put an active link into hibern8 first; the W-LUN resume exits it again.
>> If that fails, return -EBUSY to keep the host staying active without
>> a runtime PM error.
>>
>> Fixes: 57d104c153d3 ("ufs: add UFS power management support")
>> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> 
> [Severity: Low]
> 57d104c153d3 ("ufs: add UFS power management support") predates UFS clock
> gating and UFSHCD_CAP_HIBERN8_WITH_CLK_GATING.  Should the Fixes: tag cite
> 1ab27c9cf8b6 ("ufs: Add support for clock gating") instead?
> 
>> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
>> index eedd74d7dbddb..b96f8a5592b17 100644
>> --- a/drivers/ufs/core/ufshcd.c
>> +++ b/drivers/ufs/core/ufshcd.c
>> @@ -10809,6 +10809,13 @@ static int ufshcd_suspend(struct ufs_hba *hba)
>>   
>>   	if (!hba->is_powered)
>>   		return 0;
>> +
>> +	if (ufshcd_can_hibern8_during_gating(hba) &&
>> +	    ufshcd_is_link_active(hba)) {
>> +		if (ufshcd_uic_hibern8_enter(hba))
>> +			return -EBUSY;
> 
> [Severity: High]
> Can a failure in ufshcd_uic_hibern8_enter() here leave the link in
> UIC_LINK_BROKEN_STATE and cause the next W-LUN resume to fail?
> 
> Unlike __ufshcd_wl_suspend(), ufshcd_suspend() runs after the W-LUN has
> suspended and cleared hba->pm_op_in_progress to false.  When
> ufshcd_uic_hibern8_enter() fails with !hba->pm_op_in_progress,
> ufshcd_uic_pwr_ctrl() marks the link broken and schedules fatal error
> handling:
> 
> drivers/ufs/core/ufshcd.c:ufshcd_uic_pwr_ctrl() {
> 	...
> 	if (ret && !hba->pm_op_in_progress) {
> 		ufshcd_set_link_broken(hba);
> 		ufshcd_schedule_eh_work(hba);
> 	}
> 	...
> }
> 
> When __ufshcd_wl_resume() subsequently runs (either during system suspend
> rollback while eh_work is blocked on hba->host_sem, or from
> ufshcd_err_handling_prepare() -> ufshcd_rpm_get_sync() after runtime
> suspend returns -EBUSY), it only checks ufshcd_is_link_hibern8() and
> ufshcd_is_link_off(), skipping link recovery for UIC_LINK_BROKEN_STATE.
> At PM level 2, __ufshcd_wl_resume() then calls ufshcd_set_dev_pwr_mode()
> while hba->ufshcd_state is UFSHCD_STATE_EH_SCHEDULED_FATAL, and
> ufshcd_queuecommand() immediately fails the START_STOP_UNIT command with
> DID_BAD_TARGET.
> 
>> +		ufshcd_set_link_hibern8(hba);
>> +	}
> 
> [Severity: High]
> Does transitioning the link to Hibern8 in ufshcd_suspend() break link
> state symmetry between ufshcd_vops_suspend() and ufshcd_vops_resume()?
> 
> At PM levels 0 and 2, __ufshcd_wl_suspend() runs ufshcd_vops_suspend()
> while hba->uic_link_state is still UIC_LINK_ACTIVE_STATE, before
> ufshcd_suspend() enters Hibern8 and sets UIC_LINK_HIBERN8_STATE.  On
> resume, __ufshcd_wl_resume() runs ufshcd_vops_resume() before exiting
> Hibern8, so vops->resume() sees UIC_LINK_HIBERN8_STATE.
> 
> In drivers/ufs/host/ufs-exynos.c, exynos_ufs_suspend() and
> exynos_ufs_resume() both gate PHY power on !ufshcd_is_link_active(hba):
> 
> drivers/ufs/host/ufs-exynos.c:exynos_ufs_suspend() {
> 	...
> 	if (!ufshcd_is_link_active(hba))
> 		phy_power_off(ufs->phy);
> 
> 	return 0;
> }
> 
> drivers/ufs/host/ufs-exynos.c:exynos_ufs_resume() {
> 	...
> 	if (!ufshcd_is_link_active(hba))
> 		phy_power_on(ufs->phy);
> 
> 	return 0;
> }
> 
> exynos_ufs_suspend() skips phy_power_off(), while exynos_ufs_resume()
> calls phy_power_on(), leaking a ufs->phy->power_count reference on every
> suspend/resume cycle.  ufs_mtk_suspend() / ufs_mtk_resume() and
> ufs_qcom_suspend() have similar checks on ufshcd_is_link_hibern8() and
> ufshcd_is_link_active().
> 
> [Severity: Medium]
> Does setting hba->uic_link_state to UIC_LINK_HIBERN8_STATE at rpm_lvl 0
> or 2 also break ufshcd_rpm_ok_for_spm() during system suspend preparation?
> 
> drivers/ufs/core/ufshcd.c:ufshcd_rpm_ok_for_spm() {
> 	...
> 	link_state = ufs_get_pm_lvl_to_link_pwr_state(hba->spm_lvl);
> 	res = pm_runtime_suspended(dev) &&
> 	      hba->curr_dev_pwr_mode == dev_pwr_mode &&
> 	      hba->uic_link_state == link_state &&
> 	      !hba->dev_info.b_rpm_dev_flush_capable;
> 	...
> }
> 
> For PM levels 0 and 2, ufs_get_pm_lvl_to_link_pwr_state() returns
> UIC_LINK_ACTIVE_STATE.  If spm_lvl is 0 or 2, hba->uic_link_state is now
> UIC_LINK_HIBERN8_STATE, so ufshcd_rpm_ok_for_spm() returns false and
> __ufshcd_suspend_prepare() forces a runtime resume just to re-suspend into
> the same state.  Conversely, if spm_lvl is 1 or 3, hba->uic_link_state now
> matches UIC_LINK_HIBERN8_STATE and ufshcd_rpm_ok_for_spm() returns true,
> skipping system suspend even though __ufshcd_wl_suspend() and
> ufshcd_vops_suspend() only ran the active-link path.
> 
>>   	/*
>>   	 * Disable the host irq as host controller as there won't be any
>>   	 * host controller transaction expected till resume.
>>   	 */
>>   	ufshcd_disable_irq(hba);
>>   	ret = ufshcd_setup_clocks(hba, false);
>>   	if (ret) {
>>   		ufshcd_enable_irq(hba);
>>   		goto out;
>>   	}
> 
> [Severity: Medium]
> If ufshcd_setup_clocks(hba, false) fails here, does ufshcd_suspend()
> return an error while leaving the link in Hibern8 and hba->uic_link_state
> set to UIC_LINK_HIBERN8_STATE?  Also, returning -EBUSY directly when
> ufshcd_uic_hibern8_enter() fails bypasses the out: label and skips logging
> UFS_EVT_SUSPEND_ERR via ufshcd_update_evt_hist().
> 

The points seem to be valid, and, I believe, changes 2/3 and 3/3 should
be dropped from the series. Likely the root cause of the experienced
problem seen on SM8650 lies in the ufs_qcom_setup_clocks() function.

-- 
Best wishes,
Vladimir
