Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700502;
	b=cBlTlI8DUfV1RTp4FWFCh1AfLVY96Cn+Ns7D2MkjoQLUmqdySg+aEzEfVGWVUiG/fpS/
	 P3icXxErGn4tz5WqiL+zBIjas09pspAoKydy+98yOS5VvP4KAgPjwD6LVnrdKkNu8HMta
	 qU3bHcYCZ8BMtt+XvuLNeVXCN0ZxVNxJH3Lh6JfkXEweELuXmpwCtzOheaGUql8r9UPy3
	 H9yh6mppEVODEj8Y6X4UV74BnhW3C5uQDJPkQwoJWZ/H0GqZzIj+R4dBY4v3YQohUK0q4
	 KmPOsHnYVhDht13VoxmBW/LxBo5LpxrlX87TNAjgkctV3JaJzL2+K7iDHmMKGtBA4ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700502;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
	b=ugo/yXDERa1+PhQO4KlYlcB8tTCK7Ccb39fjyIBQ+5V+Ok2Z5PEqKVRQh3lSJoyx9pt6
	 lqTnmj9NmgzXqaFi3r7WTAtdFIeUID4jUPix/sceAUffLsWZo2o7ikk4SxG7pYdtw8TI+
	 O78t9Uj6mReo/dENKePOGMN4uqjbpjFbqaqniH459iMsJJ8jNbDQSfThplDPeC6UBtEv5
	 P2zBseuGSopJMKu2FoQRRHtlFBTlSn7dkw1SacSa/0pzcB4quZxE0Hdp1L81jhfkeZKen
	 jDpBBKFmIeOOCey5cniF8dVt+UvPqfMM3/QLhK/hGy7zqxXWte2V/umz7WxJ8az76rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DyRTLEWI;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431F9606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 03:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DyRTLEWI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796700501;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
	b=DyRTLEWIv2XPHSg1y7hZQvbQC4h1tINMQwLTNaF1L4Xyrzby3y8RKoac6Tirsp/jA0OPkx
	JI1uPXFswYqdDIEwEI6Lz1JinqJr0xV4gzSWSzoACXZ4mGbvpJO9RGRVUNM3BmBhS1AClX
	Wfa9wQl81ef+A3Qu6f5wfRdTzGBtTP4=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-jxHQqQDcP76GoP7aCVv0VA-1; Tue, 8 Dec 2026 03:28:19 +0000
X-MC-Unique: jxHQqQDcP76GoP7aCVv0VA-1
X-Mimecast-MFC-AGG-ID: jxHQqQDcP76GoP7aCVv0VA_1796700498
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4db89ee9994so663650f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 19:28:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700498; x=1797305298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
        b=Zm+W22GnFsdaVWSjhP0rCsc7lAuzN/uuam0YLLThmkGiS2vY9hvMWUUitzbwNNq3rd
         T3CaW8O4iF4HprKTNFm7gfw0F0TIg/l07yS3BcGWO3T10DNzufRY3hzBfk/r0cxumda3
         MruTmkxyx3tEHtlfuqU6XuZyD2p3EeqiVrpr2T3tVES+MNJPAZ5QwgmUUA5LqFjGLoWn
         5K7zj4WCFQA+Qfw6MBEv3Hd6p4iFy8f5l7kH8bfBL6uSxelQ9pOZkzih1cL+wwFR82u/
         vngjMGMG9c4gmAnkyqvj/7NSwZIvQ7Zle3t8S/aI2fDFKYcu8PjJmYb5wJNDjCmulFQu
         wyNg==
X-Forwarded-Encrypted: i=1; AL+hErH7+zcqLMhsWNrdF8rpcE1M7LHbQV9xQY/8ZQoUq33hXJJy3JLUhOrC8teyMezgl0wUGy4OjcIcw6ItaSSwsU8=@lists.linux.dev
X-Gm-Message-State: AB4q+uG99I4XAdsknqYyDsyqqLtyV1LLiALK8EOl7ed+lqLZN/yqOJTk
	wP08ycazh54M/CRx8UXaHfoY6oatiNTtOU0kP8S2NOdsRhVilSC+tIExX7dbJaHcwFhDs5cP9j2
	G92zER+KoKTlLa6vBQXOYmQwzKAs5w8G3oTIXde5aHJJ5sqYQaqRbQkvm92VeD2IGACWj1KfUOU
	p50XVOJ92I0XVJZLCAPfCOCIdIFLt6Sjtwe3YIdn2RJUER
X-Gm-Gg: AZFdTZcblvSaAehK+WnqHlOUwhT5fZr4v+0N9e8Xasuvki24pS4XnEThgbNXW+Bm8CZ
	8Fmo6asq60NZUJeo5adhBvhgKfdsIyqJc7h/6oJIwSBXusPE+uOkUOnosSm599V5qUz7BuaMrYc
	hPvqHxWOnN/GgbL9j7Yw0+D/X03o23Y3vc6BOkQ0WXB2nNSNl0uSfy39g+E1V6FYEdlW9qurhgX
	dl44cSmXfvZRZ2oig==
X-Received: by 2002:a05:6000:4716:b0:4ab:7c3:105 with SMTP id ffacd0b85a97d-4d1e974e017mr26703255f8f.22.1796700498069;
        Mon, 07 Dec 2026 19:28:18 -0800 (PST)
X-Received: by 2002:a05:6000:4716:b0:4ab:7c3:105 with SMTP id
 ffacd0b85a97d-4d1e974e017mr26703238f8f.22.1796700497727; Mon, 07 Dec 2026
 19:28:17 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125233020.1380594-9-vitorhg20080@gmail.com> <20261127161823.131126-1-vitorhg20080@gmail.com>
In-Reply-To: <20261127161823.131126-1-vitorhg20080@gmail.com>
From: Jesse Taube <jtaubepe@redhat.com>
Date: Mon, 7 Dec 2026 22:28:06 -0500
X-Gm-Features: Aa3M54pIxzyiJFO4-bDlZcEE8ttmr5reSnl0Yv1bbSMjZ5rUnrXJLURJbvweltE
Message-ID: <CADRr4bdLsu0QWGNzW3XNToY0N4zZT=gp-Ru+zs2Wmi1vOPuFJw@mail.gmail.com>
Subject: Re: [PATCH RFC v2] clocksource/drivers/timer-clint: Add Espressif
 ESP32-P4 support
To: =?UTF-8?Q?V=C3=ADtor_Hugo_Silva?= <vitorhg20080@gmail.com>
Cc: linux-riscv@lists.infradead.org, daniel.lezcano@kernel.org, 
	tglx@kernel.org, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2Sd5k4Xe5hmMwnYNDOAOh2o8sSWDBmaWQfyrGTxHErY_1796700498
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:19=E2=80=AFAM V=C3=ADtor Hugo Silva
<vitorhg20080@gmail.com> wrote:
>
> The ESP32-P4 delivers machine-mode timer interrupts through the CLIC.
> Select the ESP32-P4 handling by compatible string, parse the two-cell
> interrupt specifier and clear the timer interrupt through mtimecmp.
>
> Program mtimecmp with three 32-bit writes to prevent an intermediate
> compare value from triggering an early interrupt on RV32.
>
> Enable the ESP32-P4 mtime counter before registering the clocksource
> so it can be used even if firmware stopped it.
>
> Require CONFIG_RISCV_ESP32P4_CLIC for the ESP32-P4 compatible. The CLIC
> driver in this series supports a single hart, so this path leaves the
> software interrupt masked. Other CLINT compatibles retain their
> existing IPI setup.
>
> Tested on a Waveshare ESP32-P4-Module-DEV-KIT. Verified CLINT
> clocksource selection and delivery of timer interrupts.
>
> AI assisted with driver development.
>
> Signed-off-by: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>
> ---
> Changes in v2:

When sending a V2 you need to send the whole set again, and it is
recommended to wait at
least a week before another  version unless you messed up in the
sending process.
I'm working on using csrs for the clocksource; I recommend continuing
ontop of that.
Here is the link:
https://patchwork.kernel.org/project/linux-riscv/patch/20260625134752.31079=
59-1-jtaubepe@redhat.com/

I'm interested in this project and would also like it to be merged.
You will need someone to test it
I can do that, but there is no bootloader shared. Some direction on
how to get the kernel booted would be nice.
I would also recommend making a buildroot external package.
Something like this
https://github.com/Mr-Bossman/dbtr-buildroot
or this one
https://github.com/Mr-Bossman/pi-pico2-linux

Some of these patches are rather large and touch core RISC-V code
anything that touches boot
Code that touches boot code, particularly patches 1, 2 and 15 should be cha=
nged.
For [RFC,10/19] serial: esp32: Restore the ESP32 UART driver use the
git revert command
to generate a revert or in this case a restore commit.

The series should also have a cover letter.

Looking forward to V3

Thanks,
Jesse Taube

> - Require the ESP32-P4 CLIC configuration before probing the ESP32-P4 CLI=
NT.
> - Explain why the single-hart CLIC path leaves the software IRQ masked.
> - Compile-tested with RV32 NOMMU, both with ESP32-P4 CLIC and with
>   generic M-mode SMP.
>
> This replaces patch 8/19 from v1 and uses the CLIC support introduced
> earlier in that series.
> v1: https://lore.kernel.org/all/20261125233020.1380594-9-vitorhg20080@gma=
il.com/
>
>  drivers/clocksource/timer-clint.c | 61 +++++++++++++++++++++++++++++--
>  1 file changed, 57 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/clocksource/timer-clint.c b/drivers/clocksource/time=
r-clint.c
> index e56eee7..fa525e2 100644
> --- a/drivers/clocksource/timer-clint.c
> +++ b/drivers/clocksource/timer-clint.c
> @@ -20,6 +20,7 @@
>  #include <linux/irq.h>
>  #include <linux/irqchip/chained_irq.h>
>  #include <linux/irqdomain.h>
> +#include <linux/limits.h>
>  #include <linux/of_irq.h>
>  #include <linux/smp.h>
>  #include <linux/timex.h>
> @@ -31,6 +32,8 @@
>  #define CLINT_IPI_OFF          0
>  #define CLINT_TIMER_CMP_OFF    0x4000
>  #define CLINT_TIMER_VAL_OFF    0xbff8
> +#define ESP32P4_CLINT_MTIME_CTL_OFF    0x4010
> +#define ESP32P4_CLINT_MTIME_EN         BIT(0)
>
>  /* CLINT manages IPI and Timer for RISC-V M-mode  */
>  static u32 __iomem *clint_ipi_base;
> @@ -39,6 +42,7 @@ static u64 __iomem *clint_timer_cmp;
>  static u64 __iomem *clint_timer_val;
>  static unsigned long clint_timer_freq;
>  static unsigned int clint_timer_irq;
> +static bool clint_uses_clic __ro_after_init;
>
>  #ifdef CONFIG_RISCV_M_MODE
>  u64 __iomem *clint_time_val;
> @@ -119,6 +123,29 @@ static int clint_clock_next_event(unsigned long delt=
a,
>         return 0;
>  }
>
> +static void esp32p4_clint_write_cmp(u64 value)
> +{
> +       u32 __iomem *cmp =3D (u32 __iomem *)clint_timer_cmp;
> +
> +       /* Keep the intermediate RV32 compare values from expiring early.=
 */
> +       writel_relaxed(U32_MAX, cmp);
> +       writel_relaxed((u32)(value >> 32), cmp + 1);
> +       writel_relaxed((u32)value, cmp);
> +}
> +
> +static int esp32p4_clint_next_event(unsigned long delta,
> +                                   struct clock_event_device *ce)
> +{
> +       esp32p4_clint_write_cmp(clint_get_cycles64() + delta);
> +       return 0;
> +}
> +
> +static int esp32p4_clint_shutdown(struct clock_event_device *ce)
> +{
> +       esp32p4_clint_write_cmp(U64_MAX);
> +       return 0;
> +}
> +
>  static DEFINE_PER_CPU(struct clock_event_device, clint_clock_event) =3D =
{
>         .name           =3D "clint_clockevent",
>         .features       =3D CLOCK_EVT_FEAT_ONESHOT,
> @@ -130,13 +157,23 @@ static int clint_timer_starting_cpu(unsigned int cp=
u)
>  {
>         struct clock_event_device *ce =3D per_cpu_ptr(&clint_clock_event,=
 cpu);
>
> +       if (clint_uses_clic) {
> +               ce->set_next_event =3D esp32p4_clint_next_event;
> +               ce->set_state_shutdown =3D esp32p4_clint_shutdown;
> +               ce->set_state_oneshot_stopped =3D esp32p4_clint_shutdown;
> +               esp32p4_clint_shutdown(ce);
> +       }
> +
>         ce->cpumask =3D cpumask_of(cpu);
>         clockevents_config_and_register(ce, clint_timer_freq, 100, ULONG_=
MAX);
>
>         enable_percpu_irq(clint_timer_irq,
>                           irq_get_trigger_type(clint_timer_irq));
> -       enable_percpu_irq(clint_ipi_irq,
> -                         irq_get_trigger_type(clint_ipi_irq));
> +       /* The ESP32-P4 CLIC path runs on a single hart and needs no IPIs=
. */
> +       if (!clint_uses_clic)
> +               enable_percpu_irq(clint_ipi_irq,
> +                                 irq_get_trigger_type(clint_ipi_irq));
> +
>         return 0;
>  }
>
> @@ -155,7 +192,10 @@ static irqreturn_t clint_timer_interrupt(int irq, vo=
id *dev_id)
>  {
>         struct clock_event_device *evdev =3D this_cpu_ptr(&clint_clock_ev=
ent);
>
> -       csr_clear(CSR_IE, IE_TIE);
> +       if (clint_uses_clic)
> +               esp32p4_clint_shutdown(evdev);
> +       else
> +               csr_clear(CSR_IE, IE_TIE);
>         evdev->event_handler(evdev);
>
>         return IRQ_HANDLED;
> @@ -163,11 +203,15 @@ static irqreturn_t clint_timer_interrupt(int irq, v=
oid *dev_id)
>
>  static int __init clint_timer_init_dt(struct device_node *np)
>  {
> +       bool esp32p4 =3D of_device_is_compatible(np, "esp,esp32p4-clint")=
;
>         int rc;
>         u32 i, nr_irqs;
>         void __iomem *base;
>         struct of_phandle_args oirq;
>
> +       if (esp32p4 && !IS_ENABLED(CONFIG_RISCV_ESP32P4_CLIC))
> +               return -ENODEV;
> +
>         /*
>          * Ensure that CLINT device interrupts are either RV_IRQ_TIMER or
>          * RV_IRQ_SOFT. If it's anything else then we ignore the device.
> @@ -179,7 +223,7 @@ static int __init clint_timer_init_dt(struct device_n=
ode *np)
>                         continue;
>                 }
>
> -               if ((oirq.args_count !=3D 1) ||
> +               if (oirq.args_count !=3D (esp32p4 ? 2 : 1) ||
>                     (oirq.args[0] !=3D RV_IRQ_TIMER &&
>                      oirq.args[0] !=3D RV_IRQ_SOFT)) {
>                         pr_err("%pOFP: invalid irq %d (hwirq %d)\n",
> @@ -212,10 +256,18 @@ static int __init clint_timer_init_dt(struct device=
_node *np)
>                 return -ENODEV;
>         }
>
> +       if (esp32p4) {
> +               void __iomem *ctl =3D base + ESP32P4_CLINT_MTIME_CTL_OFF;
> +               u32 val =3D readl(ctl);
> +
> +               writel(val | ESP32P4_CLINT_MTIME_EN, ctl);
> +       }
> +
>         clint_ipi_base =3D base + CLINT_IPI_OFF;
>         clint_timer_cmp =3D base + CLINT_TIMER_CMP_OFF;
>         clint_timer_val =3D base + CLINT_TIMER_VAL_OFF;
>         clint_timer_freq =3D riscv_timebase;
> +       clint_uses_clic =3D esp32p4;
>
>  #ifdef CONFIG_RISCV_M_MODE
>         /*
> @@ -275,3 +327,4 @@ fail_iounmap:
>
>  TIMER_OF_DECLARE(clint_timer, "riscv,clint0", clint_timer_init_dt);
>  TIMER_OF_DECLARE(clint_timer1, "sifive,clint0", clint_timer_init_dt);
> +TIMER_OF_DECLARE(esp32p4_clint, "esp,esp32p4-clint", clint_timer_init_dt=
);
>
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
>
