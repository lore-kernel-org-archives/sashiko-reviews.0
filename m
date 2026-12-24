Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077354;
	b=EMQFtOMt0y7gDvrWnJSKSJDWDfHXi5kraNLkxm/dYxAS7zofVDq3g2Lg6u7fKs0ExLeq
	 /wxlBB4ZhKtpc0th3uZeG5jxJA3Ng7joKWEXfahWTE7Zp9s0DFvOLyWpCYx/WSq2CwNUZ
	 vYWkQPGFtNs15ygzaZx01vSgDdJ5x7WMK8+71K/GrWKFMhA/A3c5xj8evwd+6CQX8XRAP
	 fnVcF5kc2gbSNGNtmDIFFFle4vY62BHsnW7T340OfEX37ILlEiEn7ilO0uFfCUZobRdUb
	 9T8hhX7NoLLQ0kK4Voe71iE2jNsj45ZmtQONdAB/w34Y/uk/u+7nMCV/lOcD29AxncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077354;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=75dpHpo+DE0HRoGxo+FNfXdZRKHbB5SYQjlWYe2o6OE=;
	b=bwBl4qw0d9jjesKLi9Y2ISC0pTo/EG7M2t3mC/inix0ZI7x1EwKoI+d5qsLqG6dKJKfI
	 BLuIGjzIKTiv5rQRA6k2D5QppBu+XlRFAge3+t9wub7p9vy1nS5Af0uM678uDgOrA20vQ
	 khlfsQ9kvasgEcIaHgNXjsblIKgfNeNXI8lRhY8AM71BLmzGp9zvEeQvG/PzMEcN6WKaI
	 Fm+J1JlnTIVQv6JOlSXKdmBD4IrwOr1of/n9NIDIFOnkNKzqPiY32L5oOQpz1X5jYr5u3
	 ipSXtrmNBanJUxQiNppiP2SIZCOkpW0ktCW23LeYlKp4lrybj/e5A7GV6BgkPJKMo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24126606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 01:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24126606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8AxS_CmeyxroLgrAA--.52871S3;
	Thu, 24 Dec 2026 09:55:50 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxf8+jeyxr9PZAAA--.64899S2;
	Thu, 24 Dec 2026 09:55:49 +0800 (CST)
Subject: Re: [PATCH v2 4/4] LoongArch: KVM: Move page table walker out of lock
 in kvm_arch_flush_shadow_all()
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, Tao Cui <cui.tao@linux.dev>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-5-maobibo@loongson.cn>
 <sashiko-outbox-286705@kernel.org>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <2dd76a07-716b-b7c8-d269-4d32bc01692c@loongson.cn>
Date: Thu, 24 Dec 2026 09:56:56 +0800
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
In-Reply-To: <sashiko-outbox-286705@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxf8+jeyxr9PZAAA--.64899S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxurWUJF18Jry7tryfKF48GrX_yoWrXrWfpF
	WY9FZ8WFWktryvywnrX3WkZry2vr4UXrWxAF1Yka4fArWjgrn5uFWIyr9rCF1UArs3uayS
	vr45t345Za10yacCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8j-e5UU
	UUU==



On 2026/12/24 上午9:27, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Critical] kvm/loongarch: uninitialized ctx.list walk in
>    kvm_arch_flush_shadow_all()
> - [Critical] kvm/loongarch: NULL pgd dereference in MMU notifier
>    callbacks
> --
> 
> commit bf4514b740e89c94f98c32eacc20c92b75ab314f
> Author: Bibo Mao <maobibo@loongson.cn>
> 
> LoongArch: KVM: Move page table walker out of lock in kvm_arch_flush_shadow_all()
> 
> This commit clears kvm->arch.pgd under kvm->mmu_lock in
> kvm_arch_flush_shadow_all(), walks and frees the page table tree outside
> the lock, and guards the pgd free in kvm_arch_destroy_vm().
> 
>> diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
>> index 2eab21071859c..0850ad61c27c1 100644
>> --- a/arch/loongarch/kvm/mmu.c
>> +++ b/arch/loongarch/kvm/mmu.c
>> @@ -491,18 +491,26 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
>>   
>>   void kvm_arch_flush_shadow_all(struct kvm *kvm)
>>   {
>> +	kvm_pte_t *pgd;
>>   	kvm_ptw_ctx ctx;
>>   	struct list_head *pos, *temp;
>>   
>> -	ctx.ops = kvm_flush_pte;
>> -	ctx.flag = _KVM_FLUSH_PGTABLE;
>> -	kvm_ptw_prepare(kvm, &ctx);
>> -	INIT_LIST_HEAD(&ctx.list);
>> -
>>   	spin_lock(&kvm->mmu_lock);
>> -	kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
>> +	pgd = kvm->arch.pgd;
>> +	if (pgd)
>> +		kvm->arch.pgd = NULL;
>>   	spin_unlock(&kvm->mmu_lock);
> 
> [Severity: Critical]
> Can setting kvm->arch.pgd to NULL here cause a NULL pointer dereference in
> concurrent MMU notifier callbacks?
> 
> Contrary to the commit message, kvm_mmu_notifier_release() is also called
> from kvm_destroy_vm() -> mmu_notifier_unregister() while mm_users is still
> non-zero.  Both mmu_notifier_unregister() and mn_hlist_release() invoke
> ops->release() before unhashing the notifier and running synchronize_srcu(),
> while memslots remain active.
> 
> CPU0                                  CPU1
> kvm_destroy_vm()
>    mmu_notifier_unregister()
>      kvm_mmu_notifier_release()
>        kvm_arch_flush_shadow_all()
>          spin_lock(&kvm->mmu_lock)
>          kvm->arch.pgd = NULL
>          spin_unlock(&kvm->mmu_lock)
>          kvm_ptw_top(pgd, ...)
>                                        munmap()
>                                          ...
>                                          kvm_handle_hva_range()
>                                            spin_lock(&kvm->mmu_lock)
>                                            kvm_unmap_gfn_range()
>                                              kvm_ptw_top(NULL, ...)
>                                                <-- NULL pointer dereference
> 
> kvm_unmap_gfn_range(), kvm_age_gfn(), and kvm_test_age_gfn() (via
> kvm_populate_gpa()) all pass kvm->arch.pgd directly without checking for
> NULL, crashing the host kernel.  Checking for a NULL pgd under mmu_lock in
> those paths (or in kvm_ptw_top() and kvm_populate_gpa()) would avoid this.
will check for a NULL with pgd in other paths.
> 
>>   
>> +	if (pgd) {
>> +		ctx.ops = kvm_flush_pte;
>> +		ctx.flag = _KVM_FLUSH_PGTABLE;
>> +		kvm_ptw_prepare(kvm, &ctx);
>> +		INIT_LIST_HEAD(&ctx.list);
>> +		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
>> +
>> +		free_page((unsigned long)pgd);
>> +	}
>> +
>>   	/*
>>   	 * free pte table page after mmu_lock
>>   	 * the pte table page is linked together with ctx.list
> 
> [Severity: Critical]
> Can list_for_each_safe(pos, temp, &ctx.list) below walk an uninitialized
> ctx.list when pgd is NULL?
> 
> Both mmu_notifier_unregister() and mn_hlist_release() call ops->release()
> before unhashing subscription->hlist.  When process exit races with another
> process closing the last VM fd, both paths can enter > kvm_arch_flush_shadow_all() concurrently.
> 
> The second caller sees pgd == NULL, skips INIT_LIST_HEAD(&ctx.list) inside
> if (pgd), and passes uninitialized stack pointers to list_del() and
> free_page(), causing a kernel oops or memory corruption.  Moving the
> list_for_each_safe() loop inside if (pgd) (or returning early) avoids this.
my bad, will move list_for_each_safe() loop inside if (pgd)

Regards
Bibo Mao

