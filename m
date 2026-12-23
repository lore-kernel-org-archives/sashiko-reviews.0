Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992312;
	b=dBGoWXg3xH4JC8qWYWhE0fkBLiqRomHpUjSCHV+f/aUiK/yeej6JA7X2jpYiEXp+Y6K2
	 O8f+L5ak7mugCIRzg0YtQ/y7x4/jAD/EoIsvbhWGcdyOakGoco8QhHB5GEGNdgA1tn3tO
	 FtRwlVF0xh6EhSJyZUwF1YuYmedUTD4HEP90xr3kRWSt3qgCp1jGYpBnKk+ABjr8TqZkV
	 XfFCPE7Quygcr2eNRmTIDgQeKZZ9iDaazgQSc28zm69QNXoMhe+crIM7f7R9aYTaPO038
	 SylwEgL5EqPSFxKX6zB+vOnyIvw+XjLTbRsSeGxCA6G93dvofVH1qmgAWaXNto5kMrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992312;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=6iu39mtTVb3I5YypIycvJJBBjZgPmGeEotSBItaRRfI=;
	b=toZ8/oTZzSlvESesqcPYRKXETklm46B26k4jfQ6NPey18xLlV0EOc6v8fVShxWhGxtdl
	 duz6SKll6hwsDsd1/ONfTJAKw8Jeh74fU9UClejsTqM8DaKIvu1q6yT6XzvWLI937epL2
	 ZEY00Yct5uJ0nsAxgxhVHF2FlhFIaFQ7pTy1JfQc6D5DY7bvu+yiMdeky4WhKhIWBt63M
	 axL5MaZQFGcA6ILxJJ/ziPZvXSRMKvH/uHISu95+zVA9l3IDqowHWNY/7WF2xJHO58Q/W
	 GjPeWtU3QnJv02vpHHXJ+sResUJ3IKfs0hR2FlcYcy5wkaWeVv7+bguLcc0iipVTfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C189606A33A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 02:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C189606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8CxyLV0Lytr+W0rAA--.11923S3;
	Wed, 23 Dec 2026 10:18:28 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxNs1yLytrw5BAAA--.47799S2;
	Wed, 23 Dec 2026 10:18:28 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Remove lock parameter from
 kvm_flush_range()
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
References: <20261222114329.2019762-1-maobibo@loongson.cn>
 <sashiko-outbox-284226@kernel.org>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <7e264935-e179-fcf0-e96e-ba15779d8b19@loongson.cn>
Date: Wed, 23 Dec 2026 10:19:35 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-284226@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxNs1yLytrw5BAAA--.47799S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGw18tr4rKFy8Cw4Dtr4rXrc_yoW5Jw13pF
	W3ua9xJr4kArWv9wsrK3WxuFyfWw4kWFyUJwn8KrZYyrZ8X3Z8GFW7JrySkFWkXrn3Ga1j
	vFW3Xryrua4YvFgCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8czVUUU
	UUU==



On 2026/12/22 下午7:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] LoongArch: KVM: missing Fixes tag for
>    kvm_arch_flush_shadow_all() lock fix
> - [Low] LoongArch: KVM: inaccurate commit message and missing Fixes tag
> --
> 
> commit 04a5b62b630d196ca79344901a972c5dff096c62
> Author: Bibo Mao <maobibo@loongson.cn>
> 
>> LoongArch: KVM: Remove lock parameter from kvm_flush_range()
>>
>> kvm_flush_range() currently takes a parameter indicating whether it
>> should acquire mmu_lock. This was needed because some callers already
>> hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
>> the shadow-flush path is invoked when the VM is destroyed, so any
>> savings from skipping mmu_lock are negligible.
> 
> [Severity: Low]
> Is this description of the callers and locking accurate?
> 
> kvm_flush_range() is static and only called by kvm_arch_flush_shadow_all()
> and kvm_arch_flush_shadow_memslot(), neither of which holds kvm->mmu_lock
> (if either did, unconditionally taking kvm->mmu_lock here would
> self-deadlock).
> 
> kvm_arch_flush_shadow_all() is also not limited to an exclusive VM-destroy
> path.  It is called from kvm_mmu_notifier_release(), which runs before the
> notifier is unlinked in both mn_hlist_release() and
> mmu_notifier_unregister().
> 
> Because of that, it can race with a concurrent ->release call, other MMU
> notifier callbacks, or active vCPU page faults.  The commit message should
> describe the concurrency fix rather than framing this as a cleanup.
I am not familiar with MM subsystem. From AI prompt, there is
a race condition between mmu_notifier_unregister() and 
__mmu_notifier_release(). Assume two tasks, one calling 
mmu_notifier_unregister() as a result of a filp_close() ->flush() 
callout (task A), and the other calling mmu_notifier_release() from an 
mmput() (task B).

Will add fix tag and modify commit message.

Regards
Bibo Mao
> 
>> Drop the lock parameter and always take mmu_lock inside
>> kvm_flush_range() for simplicity.
>>
>> Signed-off-by: Bibo Mao <maobibo@loongson.cn>
> 
> [Severity: Low]
> Because acquiring kvm->mmu_lock in kvm_arch_flush_shadow_all() fixes a
> race on kvm->arch.pgd that can cause use-after-free or double free of
> page-table pages queued on ctx.list, should this include:
> 
>    Fixes: 752e2cd7b4fb ("LoongArch: KVM: Implement kvm mmu operations")
> 

