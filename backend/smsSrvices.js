class SmsServices {
    generateCode() {
        return Math.floor(1000 + Math.random() * 9000).toString();
    }


    async sendVerificationCode(phoneNumber) {
        const code = this.generateCode();

        // فقط در کنسول لاگ کن
        console.log('\n========================================');
        console.log(`📱 ارسال پیامک به شماره: ${phoneNumber}`);
        console.log(`🔐 کد تایید شما: ${code}`);
        console.log(`⏱️  این کد تا ۵ دقیقه معتبر است`);
        console.log('========================================\n');

        await new Promise(resolve => setTimeout(resolve, 1000));

        return { success: true, code };
    }
}

module.exports = new SmsServices();