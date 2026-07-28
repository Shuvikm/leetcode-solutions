class Solution {
    public int maxProduct(int[] nums) {
        int n=nums.length;
        int sum=1;
        int sd=0;
        int temp=nums[0];
        for(int i=1;i<n;i++){
            if(nums[i]>temp){
                sd=temp;
                temp=nums[i];
            }
            else if(nums[i]>sd && nums[i]<= temp){
                sd=nums[i];
            }
        }
        return (temp-1)*(sd-1);
        
    }
}